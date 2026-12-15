<?php

namespace App\Services\Csv;

use App\Models\Household;

class CsvFieldExtractor
{
    private const BOOL_TRUE_VALUES = ['Y', '1', 'YES', 'TRUE', 'PWD'];

    public static function columnGetter(array $row, array $header): \Closure
    {
        return function (array $names, int $fallbackIndex) use ($row, $header): string {
            foreach ($names as $name) {
                $idx = array_search($name, $header, true);
                if ($idx !== false && isset($row[$idx])) {
                    return trim($row[$idx]);
                }
            }
            return isset($row[$fallbackIndex]) ? trim($row[$fallbackIndex]) : '';
        };
    }

    public static function extractFields(\Closure $get): array
    {
        return [
            'headFirstName'       => $get(['head_first_name', 'first_name'], 0),
            'headMiddleName'      => $get(['head_middle_name', 'middle_name'], 1),
            'headLastName'        => $get(['head_last_name', 'last_name'], 2),
            'headBirthDate'       => $get(['head_birth_date', 'birth_date'], 13),
            'headSex'             => strtoupper($get(['head_sex', 'sex'], 14) ?: 'M'),
            'headReligion'        => $get(['head_religion'], -1),
            'headIsPwdRaw'        => $get(['head_is_pwd', 'head_pwd'], 19),
            'headIsPregnantRaw'   => $get(['head_is_pregnant'], 20),
            'householdId'         => $get(['household_id', 'household_code'], 3),
            'householdName'       => $get(['household_name'], -1),
            'email'               => $get(['email'], 4),
            'street'              => $get(['street'], 5),
            'purokSitio'          => $get(['sitio', 'sitio_name', 'purok_sitio'], 6),
            'purokName'           => $get(['purok_id', 'purok', 'purok_name'], -1),
            'barangayValue'       => $get(['barangay', 'barangay_id', 'barangay_name', 'barangay_id_or_name'], 7),
            'contactNumber'       => $get(['contact_number'], 8),
            'emergencyContact'    => $get(['emergency_contact'], 9),
            'memberFirstName'     => $get(['member_first_name'], 10),
            'memberMiddleName'    => $get(['member_middle_name'], 11),
            'memberLastName'      => $get(['member_last_name'], 12),
            'memberBirthDate'     => $get(['member_birth_date'], 13),
            'memberSex'           => strtoupper($get(['member_sex'], 14)),
            'memberRelation'      => $get(['member_relation'], 15),
            'memberCivilStatus'   => $get(['member_civil_status'], 16),
            'memberReligion'      => $get(['member_religion', 'religion'], -1),
            'memberEducation'     => $get(['member_education_level'], 17),
            'memberOccupation'    => $get(['member_occupation', 'member_profession'], 18),
            'memberIsPwdRaw'      => $get(['member_is_pwd', 'is_pwd', 'pwd', 'person_with_disability'], 19),
            'memberIsPregnantRaw' => $get(['member_is_pregnant', 'is_pregnant', 'pregnant'], 20),
            'zipCode'             => $get(['zipcode', 'zip_code', 'zip', 'postal_code'], -1) ?: '6000',
            'isNewHousehold'      => !empty($get(['head_first_name', 'first_name'], 0)) ||
                                     !empty($get(['head_last_name', 'last_name'], 2)) ||
                                     !empty($get(['household_name'], -1)),
        ];
    }

    public static function applyHeadFallbacks(array $fields): array
    {
        if (empty($fields['householdId']) || str_starts_with(strtoupper($fields['householdId']), 'NHH') || !str_starts_with(strtoupper($fields['householdId']), 'HH')) {
            $fields['householdId'] = Household::generateHouseholdId();
        }

        $fields['memberFirstName']     = $fields['memberFirstName']     ?: $fields['headFirstName'];
        $fields['memberMiddleName']    = $fields['memberMiddleName']    ?: $fields['headMiddleName'];
        $fields['memberLastName']      = $fields['memberLastName']      ?: $fields['headLastName'];
        $fields['memberBirthDate']     = $fields['memberBirthDate']     ?: $fields['headBirthDate'];
        $fields['memberSex']           = $fields['memberSex']           ?: $fields['headSex'];
        $fields['memberRelation']      = $fields['memberRelation']      ?: 'Head';
        $fields['memberReligion']      = $fields['memberReligion']      ?: ($fields['headReligion'] ?? null);
        $fields['memberIsPwdRaw']      = $fields['memberIsPwdRaw']      ?: $fields['headIsPwdRaw'];
        $fields['memberIsPregnantRaw'] = $fields['memberIsPregnantRaw'] ?: $fields['headIsPregnantRaw'];

        return $fields;
    }

    public static function parseBool(mixed $v): bool
    {
        return in_array(strtoupper(trim((string)$v)), self::BOOL_TRUE_VALUES, true);
    }
}
