<?php

namespace App\Models\Builders\Traits;

use Illuminate\Support\Facades\DB;

trait MemberLookupFilterTrait
{
    protected function applyVulnerabilityFilter(string $key, $operator, $value, string $boolean): static
    {
        return $this->whereExists(function ($q) use ($key) {
            $q->select(DB::raw(1))
              ->from('member_vulnerable_groups')
              ->join('vulnerable_groups', 'member_vulnerable_groups.vulnerable_group_id', '=', 'vulnerable_groups.vulnerable_group_id')
              ->whereColumn('member_vulnerable_groups.member_id', 'household_members.member_id')
              ->where('vulnerable_groups.vulnerable_group_key', $key);
        }, $boolean, $value ? false : true);
    }

    protected function applySeniorFilter($operator, $value, string $boolean): static
    {
        $ageLimit = now()->subYears(60)->format('Y-m-d');
        if ((bool) $value) {
            return $this->whereNotNull('birth_date', $boolean)
                        ->where('birth_date', '<=', $ageLimit, $boolean);
        }
        return $this->where(function ($q) use ($ageLimit) {
            $q->whereNull('birth_date')->orWhere('birth_date', '>', $ageLimit);
        }, null, null, $boolean);
    }

    protected function applyAgeFilter($operator, $value, string $boolean): static
    {
        $age = (int) $value;
        $op  = trim((string) $operator);

        return match ($op) {
            '>=' => $this->whereNotNull('birth_date', $boolean)
                         ->where('birth_date', '<=', now()->subYears($age)->format('Y-m-d'), $boolean),
            '>'  => $this->whereNotNull('birth_date', $boolean)
                         ->where('birth_date', '<', now()->subYears($age + 1)->format('Y-m-d'), $boolean),
            '<=' => $this->whereNotNull('birth_date', $boolean)
                         ->where('birth_date', '>=', now()->subYears($age + 1)->addDay()->format('Y-m-d'), $boolean),
            '<'  => $this->whereNotNull('birth_date', $boolean)
                         ->where('birth_date', '>', now()->subYears($age)->format('Y-m-d'), $boolean),
            '!=', '<>' => $this->where(function ($q) use ($age) {
                $q->whereNull('birth_date')
                  ->orWhere('birth_date', '>', now()->subYears($age)->format('Y-m-d'))
                  ->orWhere('birth_date', '<', now()->subYears($age + 1)->addDay()->format('Y-m-d'));
            }, null, null, $boolean),
            default => $this->whereNotNull('birth_date', $boolean)->whereBetween('birth_date', [
                now()->subYears($age + 1)->addDay()->format('Y-m-d'),
                now()->subYears($age)->format('Y-m-d')
            ], $boolean),
        };
    }

    protected function applySexFilter($operator, $value, string $boolean): static
    {
        $v        = strtolower(trim((string) $value));
        $genderId = ($v === 'm' || $v === 'male') ? 1 : 2;
        return $this->where('gender_id', '=', $genderId, $boolean);
    }

    protected function applyRelationFilter($operator, $value, string $boolean): static
    {
        $val   = trim((string) $value);
        $lower = strtolower($val);

        $mappedLabel = match ($lower) {
            'head of household', 'head', 'household head', 'leader' => 'Head of Household',
            'spouse', 'husband', 'wife', 'partner' => 'Spouse',
            'child', 'son', 'daughter', 'kid', 'kids', 'baby' => 'Child',
            'parent', 'father', 'mother', 'dad', 'mom', 'papa', 'mama' => 'Parent',
            'sibling', 'sibing', 'siblings', 'brother', 'sister', 'bro', 'sis' => 'Sibling',
            'grandchild', 'grandson', 'granddaughter', 'other relative', 'others', 'other', 'relative', 'cousin', 'aunt', 'uncle', 'nephew', 'niece', 'in-law' => 'Other Relative',
            default => $val,
        };

        $rel = DB::table('relationships')->where('relationship_label', 'like', $mappedLabel)->first()
            ?? DB::table('relationships')->where('relationship_key', 'like', $lower)->first();

        return $this->where('relationship_id', '=', $rel ? $rel->relationship_id : 0, $boolean);
    }

    protected function applyCivilStatusFilter($operator, $value, string $boolean): static
    {
        $status = DB::table('civil_statuses')->where('status_label', 'like', $value)->first();
        return $this->where('civil_status_id', '=', $status ? $status->status_id : 0, $boolean);
    }

    protected function applyEducationLevelFilter($operator, $value, string $boolean): static
    {
        $el = DB::table('education_levels')->where('education_level_label', 'like', $value)->first();
        return $this->where('education_level_id', '=', $el ? $el->education_level_id : 0, $boolean);
    }
}
