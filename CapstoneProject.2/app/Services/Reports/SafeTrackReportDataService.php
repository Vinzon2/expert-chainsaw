<?php

namespace App\Services\Reports;

use App\Models\Barangay;
use App\Models\Household;
use App\Models\Member;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

class SafeTrackReportDataService
{
    public function getData(Request $request): array
    {
        $request->validate([
            'barangay_id' => ['nullable', 'integer', 'exists:barangays,barangay_id'],
        ]);

        $activeBarangay = Barangay::resolveActive();
        $barangayId = $request->filled('barangay_id') ? (int) $request->input('barangay_id') : $activeBarangay?->barangay_id;
        $barangay = Barangay::with('city')->find($barangayId);

        $addressScope = fn ($query) => $barangayId === null ? $query->whereRaw('1 = 0') : $query->where('barangay_id', $barangayId);
        $totalHouseholds = Household::whereHas('address', $addressScope)->count();
        $totalMembers = Member::whereHas('household.address', $addressScope)->count();

        $memberTable = (new Member)->getTable();
        $hasAgeCol = Schema::hasColumn($memberTable, 'age');
        $ageFallback = $hasAgeCol ? 'age' : '0';
        $isSqlite = DB::connection()->getDriverName() === 'sqlite';
        $ageRaw = $isSqlite
            ? "COALESCE(cast(strftime('%Y', 'now') - strftime('%Y', birth_date) as integer), {$ageFallback})"
            : "COALESCE(TIMESTAMPDIFF(YEAR, birth_date, CURDATE()), {$ageFallback})";

        $memberScope = fn($q) => $q->whereHas('household.address', $addressScope);

        $childrenCount = Member::where($memberScope)->whereRaw("({$ageRaw}) < 18")->count();
        $seniorsCount  = Member::where($memberScope)->whereRaw("({$ageRaw}) >= 60")->count();
        $pwdCount      = Member::where($memberScope)->where('is_pwd', true)->count();
        $pregnantCount = Member::where($memberScope)->where('is_pregnant', true)->count();
        $adultsCount   = max(0, $totalMembers - $childrenCount - $seniorsCount);

        $vulnerableCount = Member::where($memberScope)
            ->where(function($q) use ($ageRaw) {
                $q->where('is_pwd', true)
                  ->orWhere('is_pregnant', true)
                  ->orWhereRaw("({$ageRaw}) < 18")
                  ->orWhereRaw("({$ageRaw}) >= 60");
            })->count();

        $vulnerabilityRatio = $totalMembers > 0 ? round(($vulnerableCount / $totalMembers) * 100, 1) : 0.0;

        $vulnerabilityBreakdown = collect([
            ['key' => 'children', 'label' => 'Children (< 18 yrs)', 'icon' => 'fas fa-child text-primary', 'count' => $childrenCount],
            ['key' => 'seniors', 'label' => 'Senior Citizens (60+)', 'icon' => 'fas fa-person-cane text-success', 'count' => $seniorsCount],
            ['key' => 'pwd', 'label' => 'Persons with Disability (PWD)', 'icon' => 'fas fa-wheelchair text-danger', 'count' => $pwdCount],
            ['key' => 'pregnant', 'label' => 'Pregnant Women', 'icon' => 'fas fa-person-pregnant text-danger', 'count' => $pregnantCount],
        ])->map(function ($item) use ($totalMembers) {
            $item['percentage'] = $totalMembers > 0 ? round(($item['count'] / $totalMembers) * 100, 1) : 0.0;
            return $item;
        })->sortByDesc('count')->values();

        $sitios = $this->querySitiosSummary($memberTable, $ageRaw, $barangayId);

        $households = Household::with(['address.sitio', 'members'])
            ->whereHas('address', $addressScope)
            ->orderBy('household_name')
            ->get();

        return [
            'barangay'               => $barangay,
            'barangayId'             => $barangayId,
            'totalHouseholds'        => $totalHouseholds,
            'totalMembers'           => $totalMembers,
            'childrenCount'          => $childrenCount,
            'seniorsCount'           => $seniorsCount,
            'pwdCount'               => $pwdCount,
            'pregnantCount'          => $pregnantCount,
            'adultsCount'            => $adultsCount,
            'vulnerableCount'        => $vulnerableCount,
            'vulnerabilityRatio'     => $vulnerabilityRatio,
            'vulnerabilityBreakdown' => $vulnerabilityBreakdown,
            'sitios'                 => $sitios,
            'households'             => $households,
            'availableBarangays'     => Barangay::with('city')->orderBy('barangay_name')->get(),
            'exportDate'             => now(),
        ];
    }

    private function querySitiosSummary(string $memberTable, string $ageRaw, ?int $barangayId)
    {
        $sitioExpression = "COALESCE(NULLIF(sitios.sitio_name, ''), 'No Sitio')";
        $sitios = DB::table($memberTable)
            ->join('households', "{$memberTable}.household_id", '=', 'households.household_id')
            ->join('addresses', 'households.address_id', '=', 'addresses.address_id')
            ->leftJoin('sitios', 'addresses.sitio_id', '=', 'sitios.sitio_id')
            ->select(
                DB::raw("{$sitioExpression} as sitio_name"),
                DB::raw('COUNT(DISTINCT households.household_id) as household_count'),
                DB::raw("COUNT({$memberTable}.member_id) as population"),
                DB::raw("SUM(CASE WHEN (
                    {$memberTable}.is_pwd = 1 OR {$memberTable}.is_pregnant = 1 OR
                    EXISTS(SELECT 1 FROM member_vulnerable_groups mvg JOIN vulnerable_groups vg ON mvg.vulnerable_group_id = vg.vulnerable_group_id WHERE mvg.member_id = {$memberTable}.member_id AND vg.vulnerable_group_key IN ('pwd', 'pregnant')) OR 
                    ({$ageRaw} >= 60) OR 
                    ({$ageRaw} < 18)
                ) THEN 1 ELSE 0 END) as vulnerable_count")
            )
            ->whereNull("{$memberTable}.deleted_at")
            ->whereNull('households.deleted_at')
            ->when($barangayId === null, fn ($query) => $query->whereRaw('1 = 0'), fn ($query) => $query->where('addresses.barangay_id', $barangayId))
            ->groupBy(DB::raw($sitioExpression))
            ->get();

        $highestVulnerableCount = (int) ($sitios->max('vulnerable_count') ?? 0);

        return $sitios->map(function ($row) use ($highestVulnerableCount) {
            $row->vulnerability_ratio_percent = $highestVulnerableCount > 0 ? round(($row->vulnerable_count / $highestVulnerableCount) * 100, 1) : 0.0;
            return $row;
        })->sortByDesc('vulnerable_count')->values();
    }
}
