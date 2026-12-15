<?php

namespace App\Services;

use App\Models\Member;
use Carbon\Carbon;

class MemberDataBuilder
{
    public static function build(array $data, string $householdId): array
    {
        $birthDate = $data['birth_date'] ?? null;
        $age       = $birthDate ? static::calculateAge($birthDate) : null;
        $sex       = static::normalizeSex($data['sex'] ?? 'M');
        $gender    = $sex === 'M' ? 'male' : 'female';
        $isPwd     = static::parseBooleanValue($data['is_pwd'] ?? false);

        $firstName = $data['first_name'] ?? explode(' ', trim((string) ($data['name'] ?? '')), 2)[0] ?? '';
        $lastName  = $data['last_name']  ?? (explode(' ', trim((string) ($data['name'] ?? '')), 2)[1] ?? '');

        return [
            'household_id'    => $householdId,
            'name'            => static::buildFullName(['first_name' => $firstName, 'middle_name' => $data['middle_name'] ?? null, 'last_name' => $lastName]),
            'gender'          => $gender,
            'sex'             => $sex,
            'special_needs'   => static::resolveSpecialNeeds($isPwd, $age),
            'first_name'      => $firstName,
            'middle_name'     => $data['middle_name'] ?? null,
            'last_name'       => $lastName,
            'birth_date'      => $birthDate,
            'civil_status'    => $data['civil_status']    ?? null,
            'religion'        => $data['religion']        ?? null,
            'education_level' => $data['education_level'] ?? null,
            'occupation'      => $data['occupation']      ?? null,
            'relation'        => $data['relation']        ?? null,
            'is_pwd'          => $isPwd,
            'is_pregnant'     => ($sex === 'F') && static::parseBooleanValue($data['is_pregnant'] ?? false),
            'is_graduate'     => false,
        ];
    }

    public static function buildUpdateData(Member $member, array $validated): array
    {
        $updateData = collect($validated)->reject(fn($v) => is_null($v))->toArray();

        if (isset($updateData['birth_date']) || isset($updateData['sex']) || isset($updateData['is_pwd'])) {
            $birthDate = $updateData['birth_date'] ?? $member->birth_date;
            $sexRaw    = $updateData['sex']        ?? ($member->sex === 'male' ? 'M' : 'F');
            $isPwd     = $updateData['is_pwd']     ?? $member->is_pwd;

            $age    = $birthDate ? (int) Carbon::parse($birthDate)->diffInYears(now()) : null;
            $sex    = static::normalizeSex($sexRaw);
            $gender = $sex === 'M' ? 'male' : 'female';

            $updateData['sex']           = $sex;
            $updateData['gender']        = $gender;
            $updateData['is_pregnant']   = ($sex === 'F') && (bool) ($updateData['is_pregnant'] ?? $member->is_pregnant);
            $updateData['special_needs'] = static::build(
                ['is_pwd' => $isPwd, 'first_name' => '', 'last_name' => '', 'birth_date' => $birthDate, 'sex' => $sex],
                $member->household_id
            )['special_needs'];
        }

        if (isset($updateData['first_name']) || isset($updateData['middle_name']) || isset($updateData['last_name'])) {
            $updateData['name'] = static::buildFullName([
                'first_name'  => $updateData['first_name']  ?? $member->first_name,
                'middle_name' => $updateData['middle_name'] ?? $member->middle_name,
                'last_name'   => $updateData['last_name']   ?? $member->last_name,
            ]);
        }

        return $updateData;
    }

    public static function parseBooleanValue(mixed $value): bool
    {
        if (is_bool($value)) {
            return $value;
        }
        return in_array(strtoupper(trim((string) $value)), ['1', 'Y', 'YES', 'TRUE', 'PWD'], true);
    }

    public static function normalizeSex(string $raw): string
    {
        $upper = strtoupper(trim($raw));
        if (in_array($upper, ['M', 'F'], true)) return $upper;
        return str_starts_with(strtolower($upper), 'm') ? 'M' : 'F';
    }

    public static function buildFullName(array $data): string
    {
        return trim(
            $data['first_name'] . ' ' .
            (!empty($data['middle_name']) ? $data['middle_name'] . ' ' : '') .
            $data['last_name']
        );
    }

    private static function calculateAge(string $birthDate): ?int
    {
        try {
            return (int) Carbon::parse($birthDate)->diffInYears(now());
        } catch (\Throwable) {
            return null;
        }
    }

    private static function resolveSpecialNeeds(bool $isPwd, ?int $age): string
    {
        if ($isPwd) return 'pwd';
        if ($age !== null && $age >= 60) return 'senior';
        if ($age !== null && $age < 18) return 'child';
        return 'adult';
    }
}
