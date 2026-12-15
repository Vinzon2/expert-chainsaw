<?php

namespace App\Http\Controllers\Admin\Traits;

use App\Models\Address;
use App\Models\Household;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

trait HouseholdAddressManagementTrait
{
    private function createAddressIfProvided(array $validated, int $barangayId): ?Address
    {
        $sitioName = isset($validated['sitio_id'])
            ? DB::table('sitios')->where('sitio_id', $validated['sitio_id'])->value('sitio_name')
            : null;

        return Address::create([
            'barangay_id' => $barangayId,
            'purok_sitio' => $sitioName,
            'sitio_id'    => $validated['sitio_id'] ?? null,
            'purok_id'    => $validated['purok_id'] ?? null,
            'street'      => $validated['street_address'] ?? null,
        ]);
    }

    private function syncAddress(Household $household, array $validated, int $barangayId): void
    {
        $sitioName = isset($validated['sitio_id'])
            ? DB::table('sitios')->where('sitio_id', $validated['sitio_id'])->value('sitio_name')
            : null;
        $addressData = [
            'purok_sitio' => $sitioName,
            'sitio_id'    => $validated['sitio_id'] ?? null,
            'purok_id'    => $validated['purok_id'] ?? null,
            'street'      => $validated['street_address'] ?? null,
        ];

        if ($household->address) {
            $household->address->update($addressData);
        } else {
            $address = Address::create(['barangay_id' => $barangayId, ...$addressData]);
            $household->update(['address_id' => $address->address_id]);
        }
    }

    private function updateHouseholdAndAddress(Household $household, array $validated, int $barangayId): void
    {
        DB::transaction(function () use ($household, $validated, $barangayId) {
            $household->update([
                'household_name'    => $validated['household_name'] ?? $household->household_name,
                'contact_number'    => $validated['contact_number'] ?? null,
                'email'             => $validated['email'] ?? null,
                'emergency_contact' => $validated['emergency_contact'] ?? null,
            ]);
            $this->syncAddress($household, $validated, $barangayId);
        });
    }

    private function locationOptions(int $barangayId): array
    {
        $purokNameColumn = Schema::hasColumn('puroks', 'name') ? 'name' : 'purok_name';

        return [
            'sitios' => DB::table('sitios')
                ->where('barangay_id', $barangayId)
                ->orderBy('sitio_name')
                ->get(['sitio_id', 'sitio_name']),
            'puroks' => DB::table('puroks')
                ->join('sitios', 'puroks.sitio_id', '=', 'sitios.sitio_id')
                ->where('sitios.barangay_id', $barangayId)
                ->orderBy('puroks.' . $purokNameColumn)
                ->get([
                    'puroks.purok_id',
                    'puroks.sitio_id',
                    'puroks.' . $purokNameColumn . ' as purok_name',
                ]),
        ];
    }
}
