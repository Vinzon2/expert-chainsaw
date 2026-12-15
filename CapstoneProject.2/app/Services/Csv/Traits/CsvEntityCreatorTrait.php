<?php

namespace App\Services\Csv\Traits;

use App\Models\Address;
use App\Models\Household;
use App\Models\Member;
use App\Models\Purok;
use App\Models\Sitio;
use App\Services\Csv\CsvDateParser;
use App\Services\Csv\CsvFieldExtractor;
use App\Services\MemberDataBuilder;
use InvalidArgumentException;
use Illuminate\Support\Facades\Log;

trait CsvEntityCreatorTrait
{
    protected function createAddress(array $fields, ?int $barangayId, ?Sitio $sitio, ?Purok $purok = null): Address
    {
        return Address::create([
            'barangay_id'   => $barangayId,
            'sitio_id'      => $sitio?->sitio_id,
            'purok_id'      => $purok?->purok_id,
            'street'        => $fields['street'] ?: null,
            'purok_sitio'   => $sitio?->sitio_name,
            'barangay_name' => (!$barangayId && $fields['barangayValue']) ? $fields['barangayValue'] : null,
            'zip_code'      => $fields['zipCode'] ?: '6000',
        ]);
    }

    protected function createHousehold(array $fields, Address $address): Household
    {
        return Household::create([
            'household_id'      => $fields['householdId'],
            'household_name'    => $fields['householdName'] ?: trim($fields['headFirstName'] . ' ' . $fields['headLastName'] . ' Household'),
            'email'             => $fields['email'] ?: null,
            'address_id'        => $address->address_id,
            'contact_number'    => $fields['contactNumber'] ?: null,
            'emergency_contact' => $fields['emergencyContact'] ?: null,
            'created_by'        => $this->uploadedBy,
        ]);
    }

    protected function createMemberIfPresent(array $fields, Household $household, int $rowNumber): void
    {
        if (empty($fields['memberFirstName']) && empty($fields['memberLastName'])) return;
        if (empty($fields['memberFirstName']) || empty($fields['memberLastName'])) {
            throw new InvalidArgumentException("Row {$rowNumber}: Member first and last names are required.");
        }

        $parsedDate = CsvDateParser::parse($fields['memberBirthDate']);
        if (!$parsedDate || $parsedDate >= now()->toDateString()) {
            throw new InvalidArgumentException("Row {$rowNumber}: Member birth date must be a valid date before today.");
        }

        if (trim($fields['memberSex']) !== '' && !$this->isValidSex($fields['memberSex'])) {
            throw new InvalidArgumentException("Row {$rowNumber}: Please provide a valid sex (M or F) for the member.");
        }

        $sex = MemberDataBuilder::normalizeSex($fields['memberSex'] ?: 'M');

        $memberData = MemberDataBuilder::build([
            'first_name'      => $fields['memberFirstName'],
            'middle_name'     => $fields['memberMiddleName'] ?: null,
            'last_name'       => $fields['memberLastName'],
            'birth_date'      => $parsedDate,
            'sex'             => $sex,
            'relation'        => $fields['memberRelation'] ?: null,
            'civil_status'    => $fields['memberCivilStatus'] ?: null,
            'religion'        => $fields['memberReligion'] ?: null,
            'education_level' => $fields['memberEducation'] ?: null,
            'occupation'      => $fields['memberOccupation'] ?: null,
            'is_pwd'          => CsvFieldExtractor::parseBool($fields['memberIsPwdRaw']),
            'is_pregnant'     => CsvFieldExtractor::parseBool($fields['memberIsPregnantRaw']),
        ], $household->household_id);

        $member = Member::create($memberData);

        if (!empty($member->is_household_head) || strtolower((string) $member->relation) === 'head') {
            \App\Models\User::where('household_id', $household->household_id)
                ->whereNull('member_id')
                ->update(['member_id' => $member->member_id]);
        }

        Log::info("Row {$rowNumber}: member {$memberData['name']} added to {$household->household_id}");
    }
}
