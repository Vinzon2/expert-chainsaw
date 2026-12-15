<?php

namespace App\Services;

use App\Models\Address;
use App\Models\Household;
use App\Models\Member;
use App\Models\Role;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Str;

/**
 * HouseholdApiService
 *
 * Dedicated service for handling API-specific logic for households.
 */
class HouseholdApiService
{
    /**
     * Apply search and location filters to the household query.
     */
    public function applyIndexFilters($query, Request $request): void
    {
        if ($request->filled('purok_sitio')) {
            $query->whereHas('address.sitio', fn($q) => $q->where('sitio_name', 'like', '%' . $request->purok_sitio . '%'));
        }
        if ($request->filled('barangay_id')) {
            $query->whereHas('address', fn($q) => $q->where('barangay_id', $request->barangay_id));
        }
        if ($request->filled('search')) {
            $search = $request->search;
            $query->where(fn($q) => $q->where('household_id', 'like', "%{$search}%")
                ->orWhere('household_name', 'like', "%{$search}%")
                ->orWhereHas('user', fn($uq) => $uq->whereRaw("CONCAT(COALESCE(first_name, ''), ' ', COALESCE(last_name, '')) LIKE ?", ["%{$search}%"])));
        }
    }

    /**
     * Create a household along with its address, user account, and members.
     */
    public function createHouseholdWithMembers(array $validated, $user, Role $role): Household
    {
        $members = array_merge([[
            'first_name' => $validated['head_first_name'],
            'middle_name' => $validated['head_middle_name'] ?? null,
            'last_name' => $validated['head_last_name'],
            'birth_date' => $validated['head_birth_date'] ?? null,
            'sex' => $validated['head_sex'] ?? 'M',
            'relation' => 'Head',
            'civil_status' => $validated['head_civil_status'] ?? null,
            'religion' => $validated['head_religion'] ?? null,
            'education_level' => $validated['head_education_level'] ?? null,
            'occupation' => $validated['head_occupation'] ?? null,
            'is_pwd' => $validated['head_is_pwd'] ?? false,
            'is_pregnant' => $validated['head_is_pregnant'] ?? false,
        ]], $validated['members'] ?? []);

        $address = Address::create([
            'street'        => $validated['street']        ?? null,
            'purok_sitio'   => $validated['purok_sitio']   ?? null,
            'house_number'  => $validated['house_number']  ?? null,
            'zip_code'      => $validated['zip_code']      ?? null,
            'full_address'  => $validated['full_address']  ?? null,
            'barangay_id'   => $validated['barangay_id']   ?? null,
            'barangay_name' => $validated['barangay_name'] ?? null,
        ]);

        $code      = Household::generateHouseholdId();
        $household = Household::create([
            'household_id'      => $code,
            'household_name'    => $validated['household_name'],
            'email'             => $validated['email']             ?? null,
            'address_id'        => $address->address_id,
            'contact_number'    => $validated['contact_number']    ?? null,
            'emergency_contact' => $validated['emergency_contact'] ?? null,
            'created_by'        => $user->user_id,
        ]);

        $tempPassword = 'Temp_' . Str::random(8);
        $headName     = MemberDataBuilder::buildFullName([
            'first_name'  => $validated['head_first_name'],
            'middle_name' => $validated['head_middle_name'] ?? null,
            'last_name'   => $validated['head_last_name'],
        ]);
        $userEmail = !empty($validated['email'])
            ? $validated['email']
            : strtolower("{$code}@household.local");

        $household->user()->create([
            'name'                 => $headName,
            'email'                => $userEmail,
            'password'             => bcrypt($tempPassword),
            'role_id'              => $role->role_id,
            'household_id'         => $household->household_id,
            'must_change_password' => true,
            'temp_password'        => $tempPassword,
        ]);

        foreach ($members as $memberData) {
            Member::create(MemberDataBuilder::build($memberData, $household->household_id));
        }

        return $household;
    }
}
