<?php

namespace App\Services\Analytics;

use App\Models\Barangay;
use App\Models\Household;
use App\Models\Member;
use App\Models\Sitio;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

class AnalyticsMetricsBuilder
{
    public function build(Request $request): array
    {
        $activeBarangay = Barangay::resolveActive();
        $defaultBarangayId = $activeBarangay?->barangay_id;
        $selectedBarangayId = $request->filled('barangay_id') ? (int) $request->input('barangay_id') : $defaultBarangayId;
        $selectedBarangay = Barangay::with('city')->find($selectedBarangayId);
        $sitioSearch = trim((string) $request->input('sitio_search', ''));

        $availableSitios = $selectedBarangayId === null ? collect() : Sitio::where('barangay_id', $selectedBarangayId)->orderBy('sitio_name')->get(['sitio_id', 'sitio_name']);
        $addressScope = $this->buildAddressScope($selectedBarangayId, $sitioSearch);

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

        $vulnerableMembersCount = Member::where($memberScope)
            ->where(fn($q) => $q->where('is_pwd', true)->orWhere('is_pregnant', true)->orWhereRaw("({$ageRaw}) < 18")->orWhereRaw("({$ageRaw}) >= 60"))
            ->count();

        $vulnerabilityDensityRatio = $totalMembers > 0 ? round(($vulnerableMembersCount / $totalMembers) * 100, 1) : 0.0;
        $vulnerabilityBreakdown = $this->buildVulnerabilityBreakdown($totalMembers, $childrenCount, $seniorsCount, $pwdCount, $pregnantCount);
        $genderDistribution = $this->buildGenderDistribution($memberScope);
        $ageDistribution = $this->buildAgeDistribution($memberScope, $ageRaw);

        $civilStatus = AnalyticsDistributionBuilder::buildLookup($memberTable, 'civil_statuses', 'civil_status_id', 'status_id', 'status_label', 'civil_status', $selectedBarangayId, $sitioSearch);
        $educationLevel = AnalyticsDistributionBuilder::buildLookup($memberTable, 'education_levels', 'education_level_id', 'education_level_id', 'education_level_label', 'education_level', $selectedBarangayId, $sitioSearch);
        $sitioDistribution = AnalyticsDistributionBuilder::buildSitios($memberTable, $hasAgeCol, $isSqlite, $selectedBarangayId, $sitioSearch);
        $sitioRankings = $sitioDistribution->sortByDesc('vulnerability_score')->values();

        return [
            'availableBarangays'        => Barangay::with('city')->orderBy('barangay_name')->get(),
            'availableSitios'           => $availableSitios,
            'selectedBarangayId'        => $selectedBarangayId,
            'selectedBarangay'          => $selectedBarangay,
            'sitioSearch'               => $sitioSearch,
            'totalHouseholds'           => $totalHouseholds,
            'totalMembers'              => $totalMembers,
            'childrenCount'             => $childrenCount,
            'seniorsCount'              => $seniorsCount,
            'pwdCount'                  => $pwdCount,
            'pregnantCount'             => $pregnantCount,
            'adultsCount'               => $adultsCount,
            'vulnerableMembersCount'    => $vulnerableMembersCount,
            'vulnerabilityDensityRatio' => $vulnerabilityDensityRatio,
            'vulnerabilityBreakdown'     => $vulnerabilityBreakdown,
            'maleCount'                 => Member::where($memberScope)->whereRaw("LOWER(sex) IN ('m', 'male')")->count(),
            'femaleCount'               => Member::where($memberScope)->whereRaw("LOWER(sex) IN ('f', 'female')")->count(),
            'genderDistribution'        => $genderDistribution,
            'ageDistribution'           => $ageDistribution,
            'civilStatus'               => $civilStatus,
            'educationLevel'            => $educationLevel,
            'sitioDistribution'         => $sitioDistribution,
            'sitioRankings'             => $sitioRankings,
        ];
    }

    private function buildAddressScope(?int $selectedBarangayId, string $sitioSearch): \Closure
    {
        return function ($query) use ($selectedBarangayId, $sitioSearch) {
            if ($selectedBarangayId === null) {
                $query->whereRaw('1 = 0');
                return;
            }
            $query->where('barangay_id', $selectedBarangayId);
            if ($sitioSearch !== '') {
                $query->whereHas('sitio', fn($s) => $s->where('sitio_name', 'like', "%{$sitioSearch}%"));
            }
        };
    }

    private function buildVulnerabilityBreakdown(int $total, int $c, int $s, int $pwd, int $preg)
    {
        return collect([
            ['key' => 'children', 'label' => 'Children (< 18)', 'icon' => 'fas fa-child text-primary', 'count' => $c],
            ['key' => 'seniors', 'label' => 'Seniors (60+)', 'icon' => 'fas fa-person-cane text-success', 'count' => $s],
            ['key' => 'pwd', 'label' => 'PWDs', 'icon' => 'fas fa-wheelchair text-danger', 'count' => $pwd],
            ['key' => 'pregnant', 'label' => 'Pregnant', 'icon' => 'fas fa-person-pregnant text-danger', 'count' => $preg],
        ])->map(function ($item) use ($total) {
            $item['percentage'] = $total > 0 ? round(($item['count'] / $total) * 100, 1) : 0.0;
            return $item;
        })->sortByDesc('count')->values();
    }

    private function buildGenderDistribution(\Closure $scope)
    {
        return collect([
            ['type' => 'Male',   'count' => Member::where($scope)->whereRaw("LOWER(sex) IN ('m', 'male')")->count()],
            ['type' => 'Female', 'count' => Member::where($scope)->whereRaw("LOWER(sex) IN ('f', 'female')")->count()],
        ])->filter(fn($row) => $row['count'] > 0)->values();
    }

    private function buildAgeDistribution(\Closure $scope, string $ageRaw)
    {
        return collect([
            ['range' => '0-5',   'count' => Member::where($scope)->whereRaw("({$ageRaw}) BETWEEN 0 AND 5")->count()],
            ['range' => '6-12',  'count' => Member::where($scope)->whereRaw("({$ageRaw}) BETWEEN 6 AND 12")->count()],
            ['range' => '13-17', 'count' => Member::where($scope)->whereRaw("({$ageRaw}) BETWEEN 13 AND 17")->count()],
            ['range' => '18-35', 'count' => Member::where($scope)->whereRaw("({$ageRaw}) BETWEEN 18 AND 35")->count()],
            ['range' => '36-59', 'count' => Member::where($scope)->whereRaw("({$ageRaw}) BETWEEN 36 AND 59")->count()],
            ['range' => '60+',   'count' => Member::where($scope)->whereRaw("({$ageRaw}) >= 60")->count()],
        ]);
    }
}
