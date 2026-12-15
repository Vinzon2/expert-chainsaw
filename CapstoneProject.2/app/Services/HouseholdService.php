<?php

namespace App\Services;

use App\Models\Address;
use App\Models\Household;
use App\Models\Member;
use App\Models\Role;
use App\Models\User;
use App\Services\Household\Traits\HouseholdMemberSyncTrait;
use Illuminate\Support\Facades\DB;

class HouseholdService
{
    use HouseholdMemberSyncTrait;

    public function create(array $data, string $createdBy): Household
    {
        return DB::transaction(function () use ($data, $createdBy) {
            $role    = Role::where('name', 'Household')->firstOrFail();
            $address = Address::create($this->buildAddressData($data));

            $householdCode = Household::generateHouseholdId();
            $allMembers    = $this->collectMembers($data);

            $household = Household::create([
                'household_id'      => $householdCode,
                'household_name'    => $data['household_name'] ?? 'Unnamed Household',
                'email'             => $data['email'] ?? null,
                'address_id'        => $address->address_id,
                'contact_number'    => $data['contact_number'] ?? null,
                'emergency_contact' => $data['emergency_contact'] ?? null,
                'created_by'        => $createdBy,
            ]);

            foreach ($allMembers as $memberData) {
                Member::create(MemberDataBuilder::build($memberData, $household->household_id));
            }

            $this->createHouseholdUser($household, $data, $role);

            return $household;
        });
    }

    public function update(Household $household, array $data): Household
    {
        return DB::transaction(function () use ($household, $data) {
            $memberIds = [];

            if (array_key_exists('members', $data)) {
                $this->syncMembers($household, $data['members'] ?? []);
            }

            $household->update([
                'household_name'    => $data['household_name'] ?? $household->household_name,
                'email'             => $data['email'] ?? $household->email,
                'contact_number'    => $data['contact_number'] ?? $household->contact_number,
                'emergency_contact' => $data['emergency_contact'] ?? $household->emergency_contact,
            ]);

            if ($household->address) {
                $household->address->update($this->buildAddressUpdate($data, $household->address));
            }

            return $household->fresh(['address', 'members']);
        });
    }

    public function delete(Household $household): void
    {
        DB::transaction(function () use ($household) {
            $household->members()->delete();
            User::where('household_id', $household->household_id)->delete();
            $household->address?->delete();
            $household->delete();
        });
    }

    private function buildAddressData(array $data): array
    {
        return [
            'street'        => $data['street']        ?? null,
            'purok_sitio'   => $data['purok_sitio']   ?? null,
            'house_number'  => $data['house_number']  ?? null,
            'zip_code'      => $data['zip_code']      ?? null,
            'full_address'  => $data['full_address']  ?? null,
            'barangay_id'   => $data['barangay_id']   ?? null,
            'barangay_name' => $data['barangay_name'] ?? null,
        ];
    }

    private function buildAddressUpdate(array $data, $address): array
    {
        $pick = fn($key) => array_key_exists($key, $data) ? $data[$key] : $address->$key;

        return [
            'street'        => $pick('street'),
            'purok_sitio'   => $pick('purok_sitio'),
            'house_number'  => $pick('house_number'),
            'zip_code'      => $pick('zip_code'),
            'full_address'  => $pick('full_address'),
            'barangay_id'   => $pick('barangay_id'),
            'barangay_name' => $pick('barangay_name'),
        ];
    }

    private function createHouseholdUser(Household $household, array $data, $role): void
    {
        $headName = trim(
            ($data['head_first_name'] ?? '') . ' ' .
            (!empty($data['head_middle_name']) ? $data['head_middle_name'] . ' ' : '') .
            ($data['head_last_name'] ?? '')
        );

        (new HouseholdAccountService())->provision(
            $household,
            $data['email'] ?? null,
            $headName ?: null
        );
    }
}
