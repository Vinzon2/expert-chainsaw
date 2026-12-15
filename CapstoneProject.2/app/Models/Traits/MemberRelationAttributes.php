<?php

namespace App\Models\Traits;

use Illuminate\Support\Facades\DB;

trait MemberRelationAttributes
{
    private static ?array $relationshipsCache = null;

    private static function getRelationshipsCache(): array
    {
        if (self::$relationshipsCache === null) {
            try {
                self::$relationshipsCache = DB::table('relationships')->get()->all();
            } catch (\Throwable) {
                self::$relationshipsCache = [];
            }
        }
        return self::$relationshipsCache;
    }

    public function getRelationAttribute(): ?string
    {
        $val = $this->attributes['relation'] ?? null;

        if (!$val) {
            if (!empty($this->attributes['is_household_head'])) {
                return 'Head';
            }
            $relId = $this->attributes['relationship_id'] ?? null;
            if ($relId) {
                foreach (self::getRelationshipsCache() as $r) {
                    if ($r->relationship_id == $relId) {
                        $val = $r->relationship_label;
                        break;
                    }
                }
            }
        }

        if (!$val) return null;

        return $this->normalizeRelationLabel((string) $val);
    }

    public function setRelationAttribute($value): void
    {
        $val = trim((string) $value);
        if ($val === '') {
            $this->attributes['relation']          = null;
            $this->attributes['relationship_id']   = null;
            $this->attributes['is_household_head'] = 0;
            return;
        }

        $normalizedRelation = $this->normalizeRelationLabel($val);
        $this->attributes['relation']          = $normalizedRelation;
        $this->attributes['is_household_head'] = ($normalizedRelation === 'Head') ? 1 : 0;

        $lower = strtolower($val);
        $mappedLabel = match ($lower) {
            'head of household', 'head', 'household head', 'leader' => 'head of household',
            'spouse', 'husband', 'wife', 'partner' => 'spouse',
            'child', 'son', 'daughter', 'kid', 'kids', 'baby' => 'child',
            'parent', 'father', 'mother', 'dad', 'mom', 'papa', 'mama' => 'parent',
            'sibling', 'sibing', 'siblings', 'brother', 'sister', 'bro', 'sis' => 'sibling',
            default => 'other relative',
        };

        $matchedId = null;
        $fallbackId = null;
        foreach (self::getRelationshipsCache() as $r) {
            $lbl = strtolower((string) $r->relationship_label);
            $key = strtolower((string) $r->relationship_key);
            if ($lbl === $mappedLabel || $key === $lower) {
                $matchedId = $r->relationship_id;
                break;
            }
            if ($key === 'other_relative') {
                $fallbackId = $r->relationship_id;
            }
        }

        if ($matchedId ?? $fallbackId) {
            $this->attributes['relationship_id'] = $matchedId ?? $fallbackId;
        }
    }

    private function normalizeRelationLabel(string $val): string
    {
        return match (strtolower(trim($val))) {
            'head of household', 'head', 'household head', 'leader' => 'Head',
            'spouse', 'husband', 'wife', 'partner' => 'Spouse',
            'child', 'son', 'daughter', 'kid', 'kids', 'baby' => 'Child',
            'parent', 'father', 'mother', 'dad', 'mom', 'papa', 'mama' => 'Parent',
            'sibling', 'sibing', 'siblings', 'brother', 'sister', 'bro', 'sis' => 'Sibling',
            'grandchild', 'grandson', 'granddaughter' => 'Grandchild',
            'other relative', 'others', 'other', 'relative', 'cousin', 'aunt', 'uncle', 'nephew', 'niece', 'in-law' => 'Others',
            default => trim($val),
        };
    }
}
