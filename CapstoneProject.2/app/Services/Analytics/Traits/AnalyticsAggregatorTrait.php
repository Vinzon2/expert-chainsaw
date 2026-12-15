<?php

namespace App\Services\Analytics\Traits;

use Illuminate\Support\Collection;
use Illuminate\Support\Facades\DB;

trait AnalyticsAggregatorTrait
{
    protected function fetchHouseholdCounts(): Collection
    {
        return DB::table('households')
            ->join('addresses', 'households.address_id', '=', 'addresses.id')
            ->whereNotNull('addresses.barangay_id')
            ->whereNull('households.deleted_at')
            ->groupBy('addresses.barangay_id')
            ->select('addresses.barangay_id')
            ->selectRaw('COUNT(households.id) as count')
            ->pluck('count', 'barangay_id');
    }

    protected function fetchMemberCounts(array $cutoffs): Collection
    {
        return DB::table('members')
            ->join('households', 'members.household_id', '=', 'households.id')
            ->join('addresses', 'households.address_id', '=', 'addresses.id')
            ->whereNotNull('addresses.barangay_id')
            ->whereNull('households.deleted_at')
            ->whereNull('members.deleted_at')
            ->groupBy('addresses.barangay_id')
            ->select('addresses.barangay_id')
            ->selectRaw('COUNT(members.id) as total_population')
            ->selectRaw("SUM(CASE WHEN UPPER(members.sex) = 'M' THEN 1 ELSE 0 END) as total_males")
            ->selectRaw("SUM(CASE WHEN UPPER(members.sex) = 'F' THEN 1 ELSE 0 END) as total_females")
            ->selectRaw('SUM(CASE WHEN members.is_pwd = 1 THEN 1 ELSE 0 END) as total_pwd')
            ->selectRaw('SUM(CASE WHEN members.is_pregnant = 1 THEN 1 ELSE 0 END) as total_pregnant')
            ->selectRaw('SUM(CASE WHEN members.birth_date <= ? THEN 1 ELSE 0 END) as total_seniors', [$cutoffs['senior']])
            ->selectRaw('SUM(CASE WHEN members.birth_date > ? THEN 1 ELSE 0 END) as total_children', [$cutoffs['adult']])
            ->selectRaw(
                'SUM(CASE WHEN members.birth_date <= ? AND members.birth_date > ? THEN 1 ELSE 0 END) as total_adults',
                [$cutoffs['adult'], $cutoffs['senior']]
            )
            ->get()
            ->keyBy('barangay_id');
    }

    protected function fetchHouseholdCountsByPurok(?array $locationIds): Collection
    {
        return DB::table('households')
            ->join('addresses', 'households.address_id', '=', 'addresses.address_id')
            ->leftJoin('sitios', 'addresses.sitio_id', '=', 'sitios.sitio_id')
            ->whereNotNull('addresses.barangay_id')
            ->whereNull('households.deleted_at')
            ->when($locationIds, fn($q) => $q->whereIn('addresses.barangay_id', $locationIds))
            ->groupBy('addresses.barangay_id', 'sitios.sitio_name')
            ->select('addresses.barangay_id', 'sitios.sitio_name as purok_sitio')
            ->selectRaw('COUNT(households.household_id) as total_households')
            ->get()
            ->keyBy(fn($row) => $row->barangay_id . '|' . ($row->purok_sitio ?? ''));
    }

    protected function fetchMemberStatsByPurok(array $cutoffs, ?array $locationIds): Collection
    {
        return DB::table('household_members as members')
            ->join('households', 'members.household_id', '=', 'households.household_id')
            ->join('addresses', 'households.address_id', '=', 'addresses.address_id')
            ->leftJoin('sitios', 'addresses.sitio_id', '=', 'sitios.sitio_id')
            ->whereNotNull('addresses.barangay_id')
            ->whereNull('households.deleted_at')
            ->whereNull('members.deleted_at')
            ->when($locationIds, fn($q) => $q->whereIn('addresses.barangay_id', $locationIds))
            ->groupBy('addresses.barangay_id', 'sitios.sitio_name')
            ->select('addresses.barangay_id', 'sitios.sitio_name as purok_sitio')
            ->selectRaw('COUNT(members.member_id) as total_population')
            ->selectRaw('SUM(CASE WHEN members.gender_id = 1 THEN 1 ELSE 0 END) as total_males')
            ->selectRaw('SUM(CASE WHEN members.gender_id = 2 THEN 1 ELSE 0 END) as total_females')
            ->selectRaw('SUM(CASE WHEN members.is_pwd = 1 THEN 1 ELSE 0 END) as total_pwd')
            ->selectRaw('SUM(CASE WHEN members.is_pregnant = 1 THEN 1 ELSE 0 END) as total_pregnant')
            ->selectRaw('SUM(CASE WHEN members.birth_date <= ? THEN 1 ELSE 0 END) as total_seniors', [$cutoffs['senior']])
            ->selectRaw('SUM(CASE WHEN members.birth_date > ? THEN 1 ELSE 0 END) as total_children', [$cutoffs['adult']])
            ->selectRaw(
                'SUM(CASE WHEN members.birth_date <= ? AND members.birth_date > ? THEN 1 ELSE 0 END) as total_adults',
                [$cutoffs['adult'], $cutoffs['senior']]
            )
            ->get()
            ->keyBy(fn($row) => $row->barangay_id . '|' . ($row->purok_sitio ?? ''));
    }
}
