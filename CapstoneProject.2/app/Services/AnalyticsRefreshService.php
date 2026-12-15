<?php

namespace App\Services;

use App\Models\Analytics;
use App\Models\Barangay;
use App\Services\Analytics\Traits\AnalyticsAggregatorTrait;
use Illuminate\Support\Facades\DB;

class AnalyticsRefreshService
{
    use AnalyticsAggregatorTrait;

    public function getBarangayStats(array $ageCutoffs): array
    {
        $barangays       = Barangay::with(['city.province.region'])->orderBy('name')->get();
        $householdCounts = $this->fetchHouseholdCounts();
        $memberCounts    = $this->fetchMemberCounts($ageCutoffs);

        return $barangays->map(function ($barangay) use ($householdCounts, $memberCounts) {
            $stats = $memberCounts->get($barangay->id);

            return [
                'id'               => $barangay->id,
                'name'             => $barangay->name,
                'city_name'        => $barangay->city?->name ?? '',
                'province_name'    => $barangay->city?->province?->name ?? '',
                'region_name'      => $barangay->city?->province?->region?->name ?? '',
                'households_count' => (int) ($householdCounts[$barangay->id] ?? 0),
                'total_population' => (int) ($stats->total_population ?? 0),
                'total_males'      => (int) ($stats->total_males ?? 0),
                'total_females'    => (int) ($stats->total_females ?? 0),
                'total_pwd'        => (int) ($stats->total_pwd ?? 0),
                'total_pregnant'   => (int) ($stats->total_pregnant ?? 0),
                'total_seniors'    => (int) ($stats->total_seniors ?? 0),
                'total_children'   => (int) ($stats->total_children ?? 0),
                'total_adults'     => (int) ($stats->total_adults ?? 0),
            ];
        })->all();
    }

    public function refreshAnalytics(array $ageCutoffs, ?array $locationIds = null): int
    {
        $period       = now()->startOfMonth()->toDateString();
        $updatedCount = 0;

        DB::transaction(function () use ($period, $ageCutoffs, $locationIds, &$updatedCount) {
            $householdCounts = $this->fetchHouseholdCountsByPurok($locationIds);
            $memberStats     = $this->fetchMemberStatsByPurok($ageCutoffs, $locationIds);

            $householdCounts->keys()
                ->merge($memberStats->keys())
                ->unique()
                ->each(function ($key) use ($householdCounts, $memberStats, $period, &$updatedCount) {
                    $householdRow = $householdCounts->get($key);
                    $memberRow    = $memberStats->get($key);
                    $barangayId   = $householdRow?->barangay_id ?? $memberRow?->barangay_id;

                    if (!$barangayId) return;

                    Analytics::updateOrCreate(
                        [
                            'barangay_id'   => $barangayId,
                            'purok_sitio'   => $householdRow?->purok_sitio ?? $memberRow?->purok_sitio,
                            'record_period' => $period,
                        ],
                        [
                            'total_households' => (int) ($householdRow->total_households ?? 0),
                            'total_population' => (int) ($memberRow->total_population ?? 0),
                            'total_males'      => (int) ($memberRow->total_males ?? 0),
                            'total_females'    => (int) ($memberRow->total_females ?? 0),
                            'total_pwd'        => (int) ($memberRow->total_pwd ?? 0),
                            'total_seniors'    => (int) ($memberRow->total_seniors ?? 0),
                            'total_children'   => (int) ($memberRow->total_children ?? 0),
                            'total_adults'     => (int) ($memberRow->total_adults ?? 0),
                            'total_pregnant'   => (int) ($memberRow->total_pregnant ?? 0),
                        ]
                    );

                    $updatedCount++;
                });
        });

        return $updatedCount;
    }
}
