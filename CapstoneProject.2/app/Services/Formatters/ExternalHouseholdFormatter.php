<?php

namespace App\Services\Formatters;

use App\Models\Household;
use App\Models\Member;

class ExternalHouseholdFormatter
{
    public static function formatHousehold(Household $household): array
    {
        $address = $household->address;
        $sitio = $address?->sitio;

        $members = $household->members ?? collect();
        $head = $members->firstWhere('is_household_head', 1) 
             ?? $members->firstWhere('relation', 'Head') 
             ?? $members->first();

        $seniorsCount  = $members->filter(fn($m) => (bool) $m->is_senior)->count();
        $pwdCount      = $members->where('is_pwd', 1)->count();
        $pregnantCount = $members->where('is_pregnant', 1)->count();

        return [
            'household_id'          => $household->household_id,
            'household_name'        => $household->household_name,
            'head_of_household'     => $head ? preg_replace('/\s+/', ' ', trim("{$head->first_name} {$head->middle_name} {$head->last_name}")) : null,
            'contact_number'        => $household->contact_number,
            'emergency_contact'     => $household->emergency_contact,
            'email'                 => $household->email,
            'location'              => [
                'sitio_id'          => $address?->sitio_id,
                'sitio_name'        => $sitio?->sitio_name ?? $address?->purok_sitio,
                'street'            => $address?->street,
                'barangay_id'       => $address?->barangay_id,
                'barangay_name'     => $address?->barangay?->barangay_name ?? $address?->barangay_name ?? 'Mambaling',
                'city_name'         => $address?->barangay?->city?->city_name ?? 'Cebu City',
            ],
            'member_count'          => $members->count(),
            'vulnerability_summary' => [
                'seniors_count'     => $seniorsCount,
                'pwd_count'         => $pwdCount,
                'pregnant_count'    => $pregnantCount,
                'is_vulnerable'     => ($seniorsCount + $pwdCount + $pregnantCount) > 0,
            ],
            'members'               => $members->map(fn($m) => self::formatMemberBasic($m))->values(),
        ];
    }

    public static function formatMemberBasic(Member $m): array
    {
        return [
            'member_id'         => $m->member_id,
            'first_name'        => $m->first_name,
            'middle_name'       => $m->middle_name,
            'last_name'         => $m->last_name,
            'full_name'         => preg_replace('/\s+/', ' ', trim("{$m->first_name} {$m->middle_name} {$m->last_name}")),
            'birth_date'        => $m->birth_date?->format('Y-m-d'),
            'age'               => $m->age,
            'gender'            => $m->gender ?? ($m->sex === 'M' ? 'Male' : 'Female'),
            'relation'          => $m->relation ?? 'Member',
            'is_household_head' => (bool) $m->is_household_head,
            'is_pwd'            => (bool) $m->is_pwd,
            'is_senior'         => (bool) $m->is_senior,
            'is_pregnant'       => (bool) $m->is_pregnant,
        ];
    }

    public static function formatMemberDetailed(Member $member): array
    {
        $basic = self::formatMemberBasic($member);
        $basic['household_id'] = $member->household_id;
        $basic['location'] = [
            'sitio_id'   => $member->household?->address?->sitio_id,
            'sitio_name' => $member->household?->address?->sitio?->sitio_name ?? $member->household?->address?->purok_sitio,
        ];
        return $basic;
    }
}
