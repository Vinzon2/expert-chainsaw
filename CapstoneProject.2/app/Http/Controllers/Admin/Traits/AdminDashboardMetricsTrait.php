<?php

namespace App\Http\Controllers\Admin\Traits;

use App\Models\Barangay;
use App\Models\Household;
use App\Models\Member;
use App\Models\Sitio;
use App\Models\User;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

trait AdminDashboardMetricsTrait
{
    protected function getDashboardMetrics(): array
    {
        $activeBarangay = Barangay::resolveActive();
        $mambalingId = $activeBarangay?->barangay_id;

        $barangayScope = fn ($q) => $mambalingId === null ? $q->whereRaw('1 = 0') : $q->where('barangay_id', $mambalingId);
        $totalHouseholds = Household::whereHas('address', $barangayScope)->count();

        $memberScope = fn ($q) => $q->whereHas('household.address', $barangayScope);
        $totalPopulation = Member::where($memberScope)->count();

        $adultCutoff = now()->subYears(18)->toDateString();
        $seniorCutoff = now()->subYears(60)->toDateString();
        $memberTable = (new Member)->getTable();
        $hasAgeCol = Schema::hasColumn($memberTable, 'age');

        $childrenCount = Member::where($memberScope)->where(function ($query) use ($adultCutoff, $hasAgeCol) {
            $query->whereDate('birth_date', '>', $adultCutoff);
            if ($hasAgeCol) $query->orWhere(fn ($f) => $f->whereNull('birth_date')->where('age', '<', 18));
        })->count();

        $seniorsCount = Member::where($memberScope)->where(function ($query) use ($seniorCutoff, $hasAgeCol) {
            $query->whereDate('birth_date', '<=', $seniorCutoff);
            if ($hasAgeCol) $query->orWhere(fn ($f) => $f->whereNull('birth_date')->where('age', '>=', 60));
        })->count();

        $pwdCount = Member::where($memberScope)->where('is_pwd', true)->count();
        $pregnantCount = Member::where($memberScope)->where('is_pregnant', true)->count();

        $adultsCount = Member::where($memberScope)->where(function ($query) use ($adultCutoff, $seniorCutoff, $hasAgeCol) {
            $query->whereBetween('birth_date', [$seniorCutoff, $adultCutoff]);
            if ($hasAgeCol) $query->orWhere(fn ($f) => $f->whereNull('birth_date')->whereBetween('age', [18, 59]));
        })->count();

        $sitioRankings = $this->getSitioRankings($mambalingId, $memberTable, $hasAgeCol);

        $recentHouseholds = Household::with(['address.sitio', 'members'])
            ->whereHas('address', $barangayScope)
            ->latest()
            ->take(5)
            ->get();

        $mambalingSitios = $mambalingId
            ? Sitio::with('puroks')->withCount('puroks')->where('barangay_id', $mambalingId)->orderBy('sitio_name')->get()
            : collect();

        $staffUsers = User::whereHas('role', fn ($q) => $q->whereIn('name', ['Captain', 'Encoder', 'Super Admin']))->get();

        $purokVulnerabilityData = $this->getPurokVulnerabilityData($mambalingId, $memberTable, $hasAgeCol);

        return compact(
            'totalHouseholds', 'totalPopulation', 'childrenCount', 'seniorsCount',
            'pwdCount', 'pregnantCount', 'adultsCount', 'sitioRankings',
            'recentHouseholds', 'mambalingSitios', 'staffUsers', 'purokVulnerabilityData'
        );
    }

    protected function getPurokVulnerabilityData(?int $mambalingId, string $memberTable, bool $hasAgeCol): \Illuminate\Support\Collection
    {
        if ($mambalingId === null) {
            return collect();
        }

        $adultCutoff = now()->subYears(18)->toDateString();
        $seniorCutoff = now()->subYears(60)->toDateString();

        $vulnerableMembers = Member::with(['household.address.purok', 'household.address.sitio'])
            ->whereHas('household.address', fn ($q) => $q->where('barangay_id', $mambalingId))
            ->where(function ($query) use ($adultCutoff, $seniorCutoff, $hasAgeCol) {
                $query->where('is_pwd', true)
                      ->orWhere('is_pregnant', true)
                      ->orWhereDate('birth_date', '>', $adultCutoff)
                      ->orWhereDate('birth_date', '<=', $seniorCutoff);
                if ($hasAgeCol) {
                    $query->orWhere(fn ($f) => $f->whereNull('birth_date')->where(fn ($a) => $a->where('age', '<', 18)->orWhere('age', '>=', 60)));
                }
            })
            ->get();

        $vulnerableByPurok = [];

        foreach ($vulnerableMembers as $member) {
            $address = $member->household?->address;
            $purok = $address?->purok;
            $sitio = $address?->sitio;

            $purokId = $purok?->purok_id;
            $purokName = $purok?->purok_name ?? $purok?->name ?? 'Unassigned Purok';
            $sitioId = $sitio?->sitio_id ?? $address?->sitio_id;
            $sitioName = $sitio?->sitio_name ?? $sitio?->name ?? ($address?->purok_sitio ?: 'No Sitio');

            $groupKey = $purokId ? "purok_{$purokId}" : "sitio_{$sitioId}_unassigned";

            $age = $member->birth_date ? \Carbon\Carbon::parse($member->birth_date)->age : $member->age;

            $tags = [];
            if ($age !== null && $age < 18) {
                $tags[] = ['type' => 'child', 'label' => 'Child (' . $age . ')', 'class' => 'warning text-dark', 'icon' => 'fas fa-child'];
            }
            if ($age !== null && $age >= 60) {
                $tags[] = ['type' => 'senior', 'label' => 'Senior (' . $age . ')', 'class' => 'success', 'icon' => 'fas fa-person-cane'];
            }
            if ($member->is_pwd) {
                $tags[] = ['type' => 'pwd', 'label' => 'PWD', 'class' => 'danger', 'icon' => 'fas fa-wheelchair'];
            }
            if ($member->is_pregnant) {
                $tags[] = ['type' => 'pregnant', 'label' => 'Pregnant', 'class' => 'primary', 'icon' => 'fas fa-person-pregnant'];
            }

            if (!isset($vulnerableByPurok[$groupKey])) {
                $vulnerableByPurok[$groupKey] = [
                    'group_key' => $groupKey,
                    'purok_id' => $purokId,
                    'purok_name' => $purokName,
                    'sitio_id' => $sitioId,
                    'sitio_name' => $sitioName,
                    'vulnerable_count' => 0,
                    'children_count' => 0,
                    'seniors_count' => 0,
                    'pwd_count' => 0,
                    'pregnant_count' => 0,
                    'residents' => [],
                ];
            }

            $vulnerableByPurok[$groupKey]['vulnerable_count']++;
            foreach ($tags as $t) {
                if ($t['type'] === 'child') $vulnerableByPurok[$groupKey]['children_count']++;
                if ($t['type'] === 'senior') $vulnerableByPurok[$groupKey]['seniors_count']++;
                if ($t['type'] === 'pwd') $vulnerableByPurok[$groupKey]['pwd_count']++;
                if ($t['type'] === 'pregnant') $vulnerableByPurok[$groupKey]['pregnant_count']++;
            }

            $fullName = trim($member->first_name . ' ' . (!empty($member->middle_name) ? $member->middle_name . ' ' : '') . $member->last_name);

            $vulnerableByPurok[$groupKey]['residents'][] = [
                'member_id' => $member->member_id,
                'full_name' => $fullName,
                'household_id' => $member->household_id,
                'household_name' => $member->household?->household_name ?? 'Household',
                'purok_name' => $purokName,
                'sitio_name' => $sitioName,
                'age' => $age,
                'sex' => $member->sex,
                'gender' => $member->gender ?? ($member->sex === 'F' ? 'Female' : 'Male'),
                'tags' => $tags,
            ];
        }

        return collect($vulnerableByPurok)->sortByDesc('vulnerable_count')->values();
    }

    private function getSitioRankings(?int $mambalingId, string $memberTable, bool $hasAgeCol)
    {
        $isSqlite = DB::connection()->getDriverName() === 'sqlite';
        $ageFallback = $hasAgeCol ? "{$memberTable}.age" : "0";
        $sitioExpression = "COALESCE(NULLIF(sitios.sitio_name, ''), 'No Sitio')";
        $ageExpr = $isSqlite
            ? "COALESCE(cast(strftime('%Y', 'now') - strftime('%Y', {$memberTable}.birth_date) as integer), {$ageFallback})"
            : "COALESCE(TIMESTAMPDIFF(YEAR, {$memberTable}.birth_date, CURDATE()), {$ageFallback})";

        return DB::table($memberTable)
            ->join('households', "{$memberTable}.household_id", '=', 'households.household_id')
            ->join('addresses', 'households.address_id', '=', 'addresses.address_id')
            ->leftJoin('sitios', 'addresses.sitio_id', '=', 'sitios.sitio_id')
            ->select(
                DB::raw('MAX(sitios.sitio_id) as sitio_id'),
                DB::raw("{$sitioExpression} as name"),
                DB::raw("{$sitioExpression} as purok_sitio"),
                DB::raw('COUNT(DISTINCT households.household_id) as household_count'),
                DB::raw("COUNT({$memberTable}.member_id) as member_count"),
                DB::raw("SUM(CASE WHEN (
                    {$memberTable}.is_pwd = 1 OR {$memberTable}.is_pregnant = 1 OR
                    EXISTS(SELECT 1 FROM member_vulnerable_groups mvg JOIN vulnerable_groups vg ON mvg.vulnerable_group_id = vg.vulnerable_group_id WHERE mvg.member_id = {$memberTable}.member_id AND vg.vulnerable_group_key IN ('pwd', 'pregnant')) OR
                    ({$ageExpr} >= 60) OR
                    ({$ageExpr} < 18)
                ) THEN 1 ELSE 0 END) as vulnerable_count")
            )
            ->whereNull("{$memberTable}.deleted_at")
            ->whereNull('households.deleted_at')
            ->when($mambalingId === null, fn ($q) => $q->whereRaw('1 = 0'), fn ($q) => $q->where('addresses.barangay_id', $mambalingId))
            ->groupBy(DB::raw($sitioExpression))
            ->orderByDesc('vulnerable_count')
            ->limit(10)
            ->get();
    }
}
