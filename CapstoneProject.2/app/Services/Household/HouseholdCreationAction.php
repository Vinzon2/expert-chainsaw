<?php

namespace App\Services\Household;

use App\Models\Address;
use App\Models\Barangay;
use App\Models\Household;
use App\Models\Member;
use App\Services\HouseholdAccountService;
use App\Services\MemberDataBuilder;
use Illuminate\Support\Facades\DB;

class HouseholdCreationAction
{
    public function execute(array $validated, ?Address $address, HouseholdAccountService $accountService): array
    {
        return DB::transaction(function () use ($validated, $address, $accountService) {
            $householdId = $validated['household_id'] ?? $validated['household_code'] ?? null;
            if (!$householdId || str_starts_with(strtoupper($householdId), 'NHH')) {
                $householdId = Household::generateHouseholdId();
            }

            $household = Household::create([
                'household_id'      => $householdId,
                'household_name'    => $validated['household_name'] ?? 'Household',
                'contact_number'    => $validated['contact_number'] ?? null,
                'email'             => $validated['email'] ?? null,
                'emergency_contact' => $validated['emergency_contact'] ?? null,
                'address_id'        => $address?->address_id,
                'created_by'        => auth()->id(),
            ]);

            foreach ($validated['members'] as $memberData) {
                $member = MemberDataBuilder::build($memberData, $household->household_id);
                $member['special_needs'] = $memberData['special_needs'] ?? $member['special_needs'];
                Member::create($member);
            }

            return [$household, $accountService->provision($household, $validated['email'] ?? null)];
        });
    }
}
