<?php

namespace App\Http\Controllers\Admin\Traits;

use App\Models\Barangay;
use App\Models\Household;
use App\Models\Sitio;
use Illuminate\Http\Request;

trait HouseholdQueryScopeTrait
{
    protected function buildIndexData(Request $request): array
    {
        $status = $request->input('status', 'active');
        $activeBarangay = Barangay::resolveActive();
        $defaultBarangayId = $activeBarangay?->barangay_id;

        $addressScope = $this->buildAddressScope(
            $defaultBarangayId,
            $request->input('location'),
            $request->input('barangay_id'),
            $request->input('city_id')
        );

        $walkInScope = fn($q) => $q->where(fn($w) => $w
            ->where('household_id', 'like', 'NHH-%')
            ->orWhereNull('address_id')
        );

        $activeCount = Household::where('household_id', 'not like', 'NHH-%')->whereHas('address', $addressScope)->count();
        $walkInCount = Household::withoutGlobalScope('hhPrefixOnly')->where($walkInScope)->count();
        $archivedCount = Household::onlyTrashed()->whereHas('address', $addressScope)->count();

        $withRelations = ['address.barangay.city.province.region', 'user'];
        $withRelations['members'] = match ($status) {
            'archived' => fn($m) => $m->withTrashed(),
            'walk_in'  => fn($m) => $m->withoutGlobalScope('hhMembersOnly'),
            default    => fn($m) => $m,
        };

        if ($status === 'walk_in') {
            $query = Household::withoutGlobalScope('hhPrefixOnly')->with($withRelations)->where($walkInScope);
        } elseif ($status === 'archived') {
            $query = Household::onlyTrashed()->with($withRelations)->whereHas('address', $addressScope);
        } else {
            $query = Household::query()->with($withRelations)->where('household_id', 'not like', 'NHH-%')->whereHas('address', $addressScope);
        }

        // Separate search & filter parameters for Active, Walk-In, and Archived
        $activeSearch    = $request->input('active_search');
        $walkInSearch    = $request->input('walk_in_search');
        $archivedSearch  = $request->input('archived_search');
        $activeSitioId   = $request->input('active_sitio_id');
        $archivedSitioId = $request->input('archived_sitio_id');

        if ($request->filled('search')) {
            if ($status === 'archived') $archivedSearch ??= $request->input('search');
            elseif ($status === 'walk_in') $walkInSearch ??= $request->input('search');
            else $activeSearch ??= $request->input('search');
        }
        if ($request->filled('sitio_id')) {
            if ($status === 'archived') $archivedSitioId ??= $request->input('sitio_id');
            else $activeSitioId ??= $request->input('sitio_id');
        }

        $currentSearch = match ($status) {
            'archived' => $archivedSearch,
            'walk_in'  => $walkInSearch,
            default    => $activeSearch,
        };
        $currentSitioId = $status === 'archived' ? $archivedSitioId : ($status === 'walk_in' ? null : $activeSitioId);

        if (!empty($currentSearch)) {
            $s = trim($currentSearch);
            $query->where(fn($q) => $q->where('household_id', 'like', "%{$s}%")->orWhere('household_name', 'like', "%{$s}%"));
        }
        if (!empty($currentSitioId)) {
            $query->whereHas('address', fn($q) => $q->where('sitio_id', (int) $currentSitioId));
        } elseif ($request->filled('purok_sitio')) {
            $query->whereHas('address.sitio', fn($q) => $q->where('sitio_name', 'like', '%' . $request->purok_sitio . '%'));
        }

        if ($request->filled('purok_id')) {
            $purokId = (int) $request->input('purok_id');
            $query->whereHas('address', fn($q) => $q->where('purok_id', $purokId));
        }

        $sitios = $defaultBarangayId
            ? Sitio::where('barangay_id', $defaultBarangayId)
                ->orderBy('sitio_name')
                ->get()
            : collect();

        return [
            'households'    => $query->orderBy('household_name', 'asc')->paginate(50)->withQueryString(),
            'sitios'        => $sitios,
            'status'        => $status,
            'activeCount'   => $activeCount,
            'walkInCount'   => $walkInCount,
            'archivedCount' => $archivedCount,
            'filters'       => [
                'active_search'     => $activeSearch,
                'walk_in_search'    => $walkInSearch,
                'archived_search'   => $archivedSearch,
                'active_sitio_id'   => $activeSitioId,
                'archived_sitio_id' => $archivedSitioId,
                'search'            => $currentSearch,
                'sitio_id'          => $currentSitioId,
                'purok_id'          => $request->input('purok_id'),
                'status'            => $status,
                'purok_sitio'       => $request->input('purok_sitio'),
            ],
        ];
    }

    private function buildAddressScope(?int $defaultBarangayId, ?string $locationFilter, ?int $barangayId, ?int $cityId): \Closure
    {
        return function ($q) use ($defaultBarangayId, $locationFilter, $barangayId, $cityId) {
            if (!empty($locationFilter)) {
                if (str_starts_with($locationFilter, 'city:')) {
                    $cId = (int) substr($locationFilter, 5);
                    $q->whereHas('barangay', fn($b) => $b->where('city_id', $cId));
                    return;
                } elseif (str_starts_with($locationFilter, 'barangay:')) {
                    $bId = (int) substr($locationFilter, 9);
                    $q->where('barangay_id', $bId);
                    return;
                } elseif (is_numeric($locationFilter)) {
                    $q->where('barangay_id', (int) $locationFilter);
                    return;
                } elseif (stripos($locationFilter, 'carcar') !== false || stripos($locationFilter, 'car-car') !== false) {
                    $q->whereHas('barangay.city', fn($c) => $c->where('city_name', 'like', '%Carcar%'));
                    return;
                }
            }
            if (!empty($barangayId)) {
                $q->where('barangay_id', $barangayId);
            } elseif (!empty($cityId)) {
                $q->whereHas('barangay', fn($b) => $b->where('city_id', $cityId));
            } else {
                $defaultBarangayId === null ? $q->whereRaw('1 = 0') : $q->where('barangay_id', $defaultBarangayId);
            }
        };
    }

    private function applySearchAndSitioFilters($query, Request $request): void
    {
        if ($request->filled('search')) {
            $s = $request->search;
            $query->where(fn($q) => $q->where('household_id', 'like', "%{$s}%")->orWhere('household_name', 'like', "%{$s}%"));
        }
        if ($request->filled('sitio_id')) {
            $query->whereHas('address', fn($q) => $q->where('sitio_id', (int) $request->sitio_id));
        } elseif ($request->filled('purok_sitio')) {
            $query->whereHas('address.sitio', fn($q) => $q->where('sitio_name', 'like', '%' . $request->purok_sitio . '%'));
        }
    }
}
