<?php

namespace App\Http\Controllers\Admin\Traits;

use App\Models\Barangay;
use App\Models\Household;
use App\Models\Member;
use App\Models\Purok;
use App\Models\Sitio;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

trait ResidentQueryScopeTrait
{
    protected function buildResidentIndexData(Request $request): array
    {
        $selectedHouseholdId = $request->input('household_id');
        $selectedCategory = $request->input('category');
        $selectedSitioId = $request->filled('sitio_id') ? (int) $request->input('sitio_id') : null;
        $selectedPurokId = $request->filled('purok_id') ? (int) $request->input('purok_id') : null;
        $selectedHousehold = $selectedHouseholdId
            ? Household::with('address')->find($selectedHouseholdId)
            : null;
        $activeBarangay = Barangay::resolveActive();
        $selectedBarangayId = $activeBarangay?->barangay_id;
        $selectedBarangay = Barangay::with('city')->find($selectedBarangayId);
        $selectedSitio = $selectedSitioId ? Sitio::find($selectedSitioId) : null;
        $selectedPurok = $selectedPurokId ? Purok::with('sitio')->find($selectedPurokId) : null;

        $categoryLabels = [
            'children'   => 'Children (< 18)',
            'seniors'    => 'Seniors (60+)',
            'adults'     => 'Adults (18–59)',
            'pwd'        => 'Persons with Disability (PWDs)',
            'pregnant'   => 'Pregnant Residents',
            'vulnerable' => 'Vulnerable Residents',
        ];

        $householdQuery = Household::query()->whereHas('address', function ($q) use ($selectedBarangayId, $selectedSitioId, $selectedPurokId) {
            $selectedBarangayId === null ? $q->whereRaw('1 = 0') : $q->where('barangay_id', $selectedBarangayId);
            if ($selectedSitioId !== null) {
                $q->where('sitio_id', $selectedSitioId);
            }
            if ($selectedPurokId !== null) {
                $q->where('purok_id', $selectedPurokId);
            }
        });
        $households = $householdQuery->orderBy('household_name')->get();

        if ($selectedHouseholdId && !$households->contains('household_id', $selectedHouseholdId)) {
            abort(404, 'The selected household is not available in this barangay.');
        }

        $applyMemberFilters = function ($query) use ($selectedCategory, $selectedSitioId, $selectedPurokId) {
            if ($selectedSitioId !== null) {
                $query->whereHas('household.address', fn ($q) => $q->where('sitio_id', $selectedSitioId));
            }
            if ($selectedPurokId !== null) {
                $query->whereHas('household.address', fn ($q) => $q->where('purok_id', $selectedPurokId));
            }

            if (!$selectedCategory) {
                return;
            }

            $adultCutoff = now()->subYears(18)->toDateString();
            $seniorCutoff = now()->subYears(60)->toDateString();
            $memberTable = (new Member)->getTable();
            $hasAgeCol = Schema::hasColumn($memberTable, 'age');

            match ($selectedCategory) {
                'children' => $query->where(function ($q) use ($adultCutoff, $hasAgeCol) {
                    $q->whereDate('birth_date', '>', $adultCutoff);
                    if ($hasAgeCol) {
                        $q->orWhere(fn ($f) => $f->whereNull('birth_date')->where('age', '<', 18));
                    }
                }),
                'seniors' => $query->where(function ($q) use ($seniorCutoff, $hasAgeCol) {
                    $q->whereDate('birth_date', '<=', $seniorCutoff);
                    if ($hasAgeCol) {
                        $q->orWhere(fn ($f) => $f->whereNull('birth_date')->where('age', '>=', 60));
                    }
                }),
                'adults' => $query->where(function ($q) use ($adultCutoff, $seniorCutoff, $hasAgeCol) {
                    $q->whereBetween('birth_date', [$seniorCutoff, $adultCutoff]);
                    if ($hasAgeCol) {
                        $q->orWhere(fn ($f) => $f->whereNull('birth_date')->whereBetween('age', [18, 59]));
                    }
                }),
                'pwd' => $query->where('is_pwd', true),
                'pregnant' => $query->where('is_pregnant', true),
                'vulnerable' => $query->where(function ($q) use ($adultCutoff, $seniorCutoff, $hasAgeCol) {
                    $q->where('is_pwd', true)
                      ->orWhere('is_pregnant', true)
                      ->orWhereDate('birth_date', '>', $adultCutoff)
                      ->orWhereDate('birth_date', '<=', $seniorCutoff);
                    if ($hasAgeCol) {
                        $q->orWhere(fn ($f) => $f->whereNull('birth_date')->where(fn ($ageQ) => $ageQ->where('age', '<', 18)->orWhere('age', '>=', 60)));
                    }
                }),
                default => null,
            };
        };

        if ($selectedHouseholdId) {
            $residents = Member::with('household')
                ->where('household_id', $selectedHouseholdId)
                ->tap($applyMemberFilters)
                ->orderBy('last_name', 'asc')
                ->orderBy('first_name', 'asc')
                ->paginate(50)
                ->withQueryString();
            $groupedResidents = null;
        } else {
            $residents = null;
            $groupedResidents = Member::with('household')
                ->whereHas('household.address', function ($q) use ($selectedBarangayId) {
                    $selectedBarangayId === null ? $q->whereRaw('1 = 0') : $q->where('barangay_id', $selectedBarangayId);
                })
                ->tap($applyMemberFilters)
                ->orderBy('last_name', 'asc')
                ->orderBy('first_name', 'asc')
                ->get()
                ->groupBy('household_id')
                ->sortBy(fn($m) => strtolower($m->first()->household?->household_name ?? ''));
        }

        return [
            'residents'           => $residents,
            'groupedResidents'    => $groupedResidents,
            'households'          => $households,
            'selectedHouseholdId' => $selectedHouseholdId,
            'selectedCategory'    => $selectedCategory,
            'selectedSitioId'     => $selectedSitioId,
            'selectedSitio'       => $selectedSitio,
            'selectedPurokId'     => $selectedPurokId,
            'selectedPurok'       => $selectedPurok,
            'categoryLabels'      => $categoryLabels,
            'selectedBarangayId'  => $selectedBarangayId,
            'selectedBarangay'    => $selectedBarangay,
        ];
    }

    protected function formatResidentAttributes(array $validated, bool $isPregnant): array
    {
        $gender = $validated['sex'] === 'F' ? 'Female' : 'Male';
        $fullName = trim($validated['first_name'] . ' ' . (!empty($validated['middle_name']) ? $validated['middle_name'] . ' ' : '') . $validated['last_name']);

        return [
            'name'            => $fullName,
            'first_name'      => $validated['first_name'],
            'middle_name'     => $validated['middle_name'] ?? null,
            'last_name'       => $validated['last_name'],
            'birth_date'      => $validated['birth_date'] ?? null,
            'sex'             => $validated['sex'],
            'gender'          => $gender,
            'relation'        => $validated['relation'],
            'civil_status'    => $validated['civil_status'],
            'religion'        => $validated['religion'] ?? null,
            'education_level' => $validated['education_level'] ?? null,
            'occupation'      => $validated['occupation'] ?? null,
            'is_pwd'          => !empty($validated['is_pwd']),
            'is_pregnant'     => $isPregnant,
            'special_needs'   => $validated['special_needs'] ?? null,
        ];
    }
}
