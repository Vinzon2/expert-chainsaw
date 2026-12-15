<?php

namespace App\Models\Traits;

use Illuminate\Support\Facades\DB;

trait MemberAttributes
{
    use MemberRelationAttributes, MemberSocioEconomicAttributes;

    private static bool $gendersEnsured = false;

    public function getAgeAttribute(): ?int
    {
        if ($this->birth_date instanceof \Carbon\CarbonInterface) {
            return $this->birth_date->age;
        }
        if (!empty($this->birth_date)) {
            try {
                return \Carbon\Carbon::parse($this->birth_date)->age;
            } catch (\Throwable) {
                return null;
            }
        }
        return null;
    }

    public function setAgeAttribute($value): void
    {
    }

    public function getFullNameAttribute(): string
    {
        return trim(
            $this->first_name . ' ' .
            ($this->middle_name ? $this->middle_name . ' ' : '') .
            $this->last_name
        );
    }

    public function getNameAttribute(): ?string
    {
        return $this->full_name;
    }

    public function setNameAttribute($value): void
    {
    }

    public function getSexAttribute(): ?string
    {
        $genderId = $this->attributes['gender_id'] ?? null;
        if ($genderId == 1) return 'M';
        if ($genderId == 2) return 'F';
        return null;
    }

    public function setSexAttribute($value): void
    {
        $val    = strtolower(trim((string) $value));
        $isMale = ($val === 'm' || $val === 'male');

        if (!self::$gendersEnsured) {
            self::$gendersEnsured = true;
            try {
                if (!DB::table('genders')->where('gender_id', 1)->exists()) {
                    DB::table('genders')->insertOrIgnore([
                        ['gender_id' => 1, 'gender_key' => 'male', 'gender_label' => 'Male'],
                        ['gender_id' => 2, 'gender_key' => 'female', 'gender_label' => 'Female'],
                    ]);
                }
            } catch (\Throwable) {
            }
        }

        $this->attributes['gender_id'] = $isMale ? 1 : 2;
    }

    public function getGenderAttribute(): ?string
    {
        return $this->getSexAttribute() === 'M' ? 'Male' : ($this->getSexAttribute() === 'F' ? 'Female' : null);
    }

    public function setGenderAttribute($value): void
    {
        $this->setSexAttribute($value);
    }
}
