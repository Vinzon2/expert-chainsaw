<?php

namespace App\Models\Traits;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

trait MemberLifecycleTrait
{
    private static ?array $cachedTableColumns = null;
    private static ?array $vulnerableGroupsCache = null;

    private static function getTableColumnsMap(string $table): array
    {
        if (self::$cachedTableColumns === null) {
            try {
                self::$cachedTableColumns = array_flip(Schema::getColumnListing($table));
            } catch (\Throwable) {
                self::$cachedTableColumns = [];
            }
        }
        return self::$cachedTableColumns;
    }

    public static function generateMemberId(?string $householdId = null): string
    {
        $hhDigits = '0000';
        if (!empty($householdId)) {
            if (preg_match('/(?:HH-\d{4}-|HH-)?(\d+)$/i', $householdId, $matches)) {
                $hhDigits = $matches[1];
            } else {
                $hhDigits = preg_replace('/\D/', '', $householdId) ?: '0000';
            }
        }

        $maxInc = 0;
        if (!empty($householdId)) {
            $existing = static::withTrashed()->withoutGlobalScopes()
                ->where('household_id', $householdId)
                ->pluck('member_id');

            foreach ($existing as $id) {
                if (preg_match('/^HM-' . preg_quote($hhDigits, '/') . '-(\d+)$/i', (string) $id, $m)) {
                    $inc = (int) $m[1];
                    if ($inc > $maxInc) {
                        $maxInc = $inc;
                    }
                }
            }
        }

        $nextInc = $maxInc + 1;
        return "HM-{$hhDigits}-{$nextInc}";
    }

    protected function normalizeAttributesForSchema(): void
    {
        unset($this->attributes['age'], $this->attributes['is_senior']);
        $cols = self::getTableColumnsMap($this->getTable());
        if (!empty($cols)) {
            $this->attributes = array_intersect_key($this->attributes, $cols);
        }
    }

    public static function sanitizeInsertData(array $data): array
    {
        $clean = [];
        foreach ($data as $key => $value) {
            if (is_string($key) || is_int($key)) {
                $clean[$key] = $value;
            }
        }

        unset($clean['age'], $clean['is_senior']);
        $cols = self::getTableColumnsMap((new static)->getTable());
        return !empty($cols) ? array_intersect_key($clean, $cols) : $clean;
    }

    protected function syncVulnerabilityGroup(string $key, ?bool $flag): void
    {
        if (!$flag) {
            return;
        }

        if (self::$vulnerableGroupsCache === null) {
            try {
                self::$vulnerableGroupsCache = DB::table('vulnerable_groups')
                    ->pluck('vulnerable_group_id', 'vulnerable_group_key')
                    ->all();
            } catch (\Throwable) {
                self::$vulnerableGroupsCache = [];
            }
        }

        $groupId = self::$vulnerableGroupsCache[$key] ?? null;
        if ($groupId) {
            DB::table('member_vulnerable_groups')->insertOrIgnore([
                'member_id'           => $this->member_id,
                'vulnerable_group_id' => $groupId,
            ]);
        }
    }
}
