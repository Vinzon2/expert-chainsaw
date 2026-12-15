<?php

namespace App\Services;

use App\Models\Household;
use App\Models\Member;
use App\Models\User;
use App\Services\Dashboard\Traits\SitioVulnerabilityRankingTrait;
use Illuminate\Support\Facades\DB;

class DashboardService
{
    use SitioVulnerabilityRankingTrait;

    public function __construct(
        private readonly AnalyticsRefreshService $analyticsService
    ) {}

    public function getStats(): array
    {
        $cutoffs = $this->ageCutoffs();

        return [
            'totalHouseholds' => Household::count(),
            'totalMembers'    => Member::count(),
            'totalPWD'        => Member::where('is_pwd', true)->count(),
            'totalPregnant'   => Member::where('is_pregnant', true)->count(),
            'totalSeniors'    => Member::whereDate('birth_date', '<=', $cutoffs['senior'])->count(),
            'totalAdults'     => Member::whereDate('birth_date', '<=', $cutoffs['adult'])
                ->whereDate('birth_date', '>', $cutoffs['senior'])
                ->count(),
            'totalChildren'   => Member::whereDate('birth_date', '>', $cutoffs['adult'])->count(),
            'totalUsers'      => User::count(),
            'totalCaptains'   => User::whereHas('role', fn ($q) => $q->where('name', 'Captain'))->count(),
        ];
    }

    public function getAgeDistribution(): array
    {
        $cutoffs = $this->ageCutoffs();

        return [
            'children' => Member::whereDate('birth_date', '>', $cutoffs['adult'])->count(),
            'adults'   => Member::whereDate('birth_date', '<=', $cutoffs['adult'])
                ->whereDate('birth_date', '>', $cutoffs['senior'])
                ->count(),
            'seniors'  => Member::whereDate('birth_date', '<=', $cutoffs['senior'])->count(),
        ];
    }

    public function getBarangayStats(): array
    {
        return $this->analyticsService->getBarangayStats($this->ageCutoffs());
    }

    public function getMembersByBarangay(): array
    {
        $memberTable = (new Member)->getTable();
        return DB::table($memberTable)
            ->join('households', "{$memberTable}.household_id", '=', 'households.household_id')
            ->join('addresses', 'households.address_id', '=', 'addresses.address_id')
            ->join('barangays', 'addresses.barangay_id', '=', 'barangays.barangay_id')
            ->whereNull('households.deleted_at')
            ->where('households.household_id', 'like', 'HH%')
            ->whereNull("{$memberTable}.deleted_at")
            ->groupBy('barangays.barangay_id', 'barangays.barangay_name')
            ->select('barangays.barangay_name as name')
            ->selectRaw("COUNT({$memberTable}.member_id) as count")
            ->orderBy('barangays.barangay_name')
            ->get()
            ->all();
    }

    public function getRecentHouseholds(int $limit = 5): array
    {
        return Household::with(['address.barangay.city.province.region'])
            ->latest()
            ->take($limit)
            ->get()
            ->map(fn ($household) => [
                'id'             => $household->household_id,
                'household_id'   => $household->household_id,
                'household_name' => $household->household_name,
                'address' => [
                    'street'      => $household->address?->street,
                    'purok_sitio' => $household->address?->purok_sitio,
                    'barangay'    => $household->address?->barangay ? ['name' => $household->address->barangay->name] : null,
                ],
                'contact_number' => $household->contact_number,
                'member_count'   => $household->member_count,
                'population'     => $household->member_count,
                'created_at'     => $household->created_at?->toDateTimeString(),
            ])
            ->all();
    }

    public function refreshAnalytics(?array $locationIds = null): int
    {
        return $this->analyticsService->refreshAnalytics($this->ageCutoffs(), $locationIds);
    }

    private function ageCutoffs(): array
    {
        return [
            'adult'  => now()->subYears(18)->toDateString(),
            'senior' => now()->subYears(60)->toDateString(),
        ];
    }
}
