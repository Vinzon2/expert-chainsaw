<?php

namespace App\Services\Analytics;

use Illuminate\Support\Facades\DB;

class AnalyticsDistributionBuilder
{
    public static function buildLookup($memberTable, $table, $fk, $pk, $labelCol, $alias, ?int $bId, string $search)
    {
        return DB::table($memberTable)
            ->join($table, "{$memberTable}.{$fk}", '=', "{$table}.{$pk}")
            ->join('households', "{$memberTable}.household_id", '=', 'households.household_id')
            ->join('addresses', 'households.address_id', '=', 'addresses.address_id')
            ->leftJoin('sitios', 'addresses.sitio_id', '=', 'sitios.sitio_id')
            ->select("{$table}.{$labelCol} as {$alias}", DB::raw('COUNT(*) as count'))
            ->whereNull("{$memberTable}.deleted_at")
            ->whereNull('households.deleted_at')
            ->when($bId === null, fn($q) => $q->whereRaw('1 = 0'), fn($q) => $q->where('addresses.barangay_id', $bId))
            ->when($search !== '', fn($q) => $q->whereRaw("COALESCE(NULLIF(sitios.sitio_name, ''), 'No Sitio') LIKE ?", ["%{$search}%"]))
            ->groupBy("{$table}.{$labelCol}")
            ->get();
    }

    public static function buildSitios($memberTable, bool $hasAge, bool $isSqlite, ?int $bId, string $search)
    {
        $ageFallback = $hasAge ? "{$memberTable}.age" : "0";
        $ageExpr = $isSqlite ? "COALESCE(cast(strftime('%Y', 'now') - strftime('%Y', {$memberTable}.birth_date) as integer), {$ageFallback})" : "COALESCE(TIMESTAMPDIFF(YEAR, {$memberTable}.birth_date, CURDATE()), {$ageFallback})";
        $sitioExpression = "COALESCE(NULLIF(sitios.sitio_name, ''), 'No Sitio')";

        $rows = DB::table($memberTable)
            ->join('households', "{$memberTable}.household_id", '=', 'households.household_id')
            ->join('addresses', 'households.address_id', '=', 'addresses.address_id')
            ->leftJoin('sitios', 'addresses.sitio_id', '=', 'sitios.sitio_id')
            ->select(
                DB::raw("{$sitioExpression} as sitio_name"),
                DB::raw('COUNT(DISTINCT households.household_id) as household_count'),
                DB::raw("COUNT({$memberTable}.member_id) as population"),
                DB::raw("SUM(CASE WHEN ({$ageExpr} < 18) THEN 1 ELSE 0 END) as children_count"),
                DB::raw("SUM(CASE WHEN ({$ageExpr} >= 60) THEN 1 ELSE 0 END) as seniors_count"),
                DB::raw("SUM(CASE WHEN ({$memberTable}.is_pwd = 1 OR EXISTS(SELECT 1 FROM member_vulnerable_groups mvg JOIN vulnerable_groups vg ON mvg.vulnerable_group_id = vg.vulnerable_group_id WHERE mvg.member_id = {$memberTable}.member_id AND vg.vulnerable_group_key = 'pwd')) THEN 1 ELSE 0 END) as pwd_count"),
                DB::raw("SUM(CASE WHEN ({$memberTable}.is_pregnant = 1 OR EXISTS(SELECT 1 FROM member_vulnerable_groups mvg JOIN vulnerable_groups vg ON mvg.vulnerable_group_id = vg.vulnerable_group_id WHERE mvg.member_id = {$memberTable}.member_id AND vg.vulnerable_group_key = 'pregnant')) THEN 1 ELSE 0 END) as pregnant_count"),
                DB::raw("SUM(CASE WHEN ({$memberTable}.is_pwd = 1 OR {$memberTable}.is_pregnant = 1 OR EXISTS(SELECT 1 FROM member_vulnerable_groups mvg JOIN vulnerable_groups vg ON mvg.vulnerable_group_id = vg.vulnerable_group_id WHERE mvg.member_id = {$memberTable}.member_id AND vg.vulnerable_group_key IN ('pwd', 'pregnant')) OR ({$ageExpr} >= 60) OR ({$ageExpr} < 18)) THEN 1 ELSE 0 END) as vulnerable_count")
            )
            ->whereNull("{$memberTable}.deleted_at")
            ->whereNull('households.deleted_at')
            ->when($bId === null, fn($q) => $q->whereRaw('1 = 0'), fn($q) => $q->where('addresses.barangay_id', $bId))
            ->when($search !== '', fn($q) => $q->whereRaw("COALESCE(NULLIF(sitios.sitio_name, ''), 'No Sitio') LIKE ?", ["%{$search}%"]))
            ->groupBy(DB::raw($sitioExpression))
            ->get();

        $maxV = $rows->max('vulnerable_count') ?? 0;
        return $rows->map(function ($row) use ($maxV) {
            $row->vulnerability_ratio_percent = $maxV > 0 ? round(($row->vulnerable_count / $maxV) * 100, 1) : 0.0;
            $row->vulnerability_score = ($row->children_count * 1.0) + ($row->seniors_count * 1.5) + ($row->pwd_count * 2.0) + ($row->pregnant_count * 1.5);
            return $row;
        })->sortBy([['vulnerable_count', 'desc'], ['sitio_name', 'asc']])->values();
    }
}
