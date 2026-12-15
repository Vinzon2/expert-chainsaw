<?php

namespace App\Models\Traits;

use Illuminate\Support\Facades\DB;

trait MemberSocioEconomicAttributes
{
    private static ?array $civilStatusesCache = null;
    private static ?array $educationLevelsCache = null;
    private static ?array $occupationsCache = null;

    private static function initSocioCaches(): void
    {
        if (self::$civilStatusesCache === null) {
            try {
                self::$civilStatusesCache = DB::table('civil_statuses')->get()->all();
                self::$educationLevelsCache = DB::table('education_levels')->get()->all();
                self::$occupationsCache = DB::table('occupations')->get()->all();
            } catch (\Throwable) {
                self::$civilStatusesCache = [];
                self::$educationLevelsCache = [];
                self::$occupationsCache = [];
            }
        }
    }

    public function getCivilStatusAttribute(): ?string
    {
        $val = $this->attributes['civil_status'] ?? null;
        if (!$val && ($statusId = $this->attributes['civil_status_id'] ?? null)) {
            self::initSocioCaches();
            foreach (self::$civilStatusesCache as $s) {
                if ($s->status_id == $statusId) return $s->status_label;
            }
        }
        return $val;
    }

    public function setCivilStatusAttribute($value): void
    {
        $val = trim((string) $value);
        $this->attributes['civil_status'] = $val;
        self::initSocioCaches();

        $lower = strtolower($val);
        foreach (self::$civilStatusesCache as $s) {
            if (strtolower((string) $s->status_label) === $lower) {
                $this->attributes['civil_status_id'] = $s->status_id;
                break;
            }
        }
    }

    public function getEducationLevelAttribute(): ?string
    {
        $val = $this->attributes['education_level'] ?? null;
        if (!$val && ($elId = $this->attributes['education_level_id'] ?? null)) {
            self::initSocioCaches();
            foreach (self::$educationLevelsCache as $el) {
                if ($el->education_level_id == $elId) return $el->education_level_label;
            }
        }
        return $val;
    }

    public function setEducationLevelAttribute($value): void
    {
        $val = trim((string) $value);
        $this->attributes['education_level'] = $val;
        self::initSocioCaches();

        $lower = strtolower($val);
        foreach (self::$educationLevelsCache as $el) {
            if (strtolower((string) $el->education_level_label) === $lower) {
                $this->attributes['education_level_id'] = $el->education_level_id;
                break;
            }
        }
    }

    public function getOccupationAttribute(): ?string
    {
        $val = $this->attributes['occupation'] ?? null;
        if (is_numeric($val)) {
            self::initSocioCaches();
            foreach (self::$occupationsCache as $occ) {
                if ($occ->occuaption_id == (int) $val) return $occ->occupation_name;
            }
        }
        return $val;
    }

    public function setOccupationAttribute($value): void
    {
        $val = trim((string) $value);
        if ($val === '') {
            $this->attributes['occupation'] = null;
            return;
        }

        self::initSocioCaches();
        $lower = strtolower($val);
        foreach (self::$occupationsCache as $occ) {
            if (strtolower((string) $occ->occupation_name) === $lower) {
                $this->attributes['occupation'] = $occ->occuaption_id;
                return;
            }
        }

        try {
            $maxId = 0;
            foreach (self::$occupationsCache as $occ) {
                if ($occ->occuaption_id > $maxId) $maxId = (int) $occ->occuaption_id;
            }
            $newId = $maxId + 1;
            DB::table('occupations')->insert(['occuaption_id' => $newId, 'occupation_name' => $val]);
            self::$occupationsCache[] = (object) ['occuaption_id' => $newId, 'occupation_name' => $val];
            $this->attributes['occupation'] = $newId;
        } catch (\Throwable) {
            $this->attributes['occupation'] = $val;
        }
    }

    public function getSpecialNeedsAttribute(): ?string
    {
        return $this->attributes['special_needs'] ?? null;
    }

    public function setSpecialNeedsAttribute($value): void
    {
        $this->attributes['special_needs'] = $value;
    }
}
