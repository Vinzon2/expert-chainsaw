<?php

namespace App\Models;

use App\Models\Builders\RoleQueryBuilder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Str;

/**
 * Role Model
 * 
 * Represents user access roles (table: roles).
 * 
 * CLEAN CODE DELEGATION STRUCTURE:
 * 1. Display Name Normalization: Resolves role names transparently through the DISPLAY_NAME_MAP constant.
 * 2. Scope & Filter Queries: Delegated to Builders\RoleQueryBuilder to map key filter checks.
 */
class Role extends Model
{
    protected $primaryKey = 'role_id';
    public    $keyType    = 'int';
    public    $incrementing = false;
    public    $timestamps = false;

    protected $fillable = ['name', 'role_id', 'role_key', 'role_name'];

    /** Map of normalized role keys to their canonical display names */
    private const DISPLAY_NAME_MAP = [
        'super_admin' => 'Super Admin',
        'operations_admin' => 'Super Admin',
        'admin'       => 'Captain',
        'captain'     => 'Captain',
        'evac_admin'  => 'Moderator',
        'moderator'   => 'Moderator',
        'evac_personnel'  => 'Personnel',
        'personnel'   => 'Personnel',
        'personel'    => 'Personnel',
        'rescuer'     => 'Personnel',
        'encoder'     => 'Encoder',
        'household_resident' => 'Household',
        'household'   => 'Household',
    ];

    // ── Lifecycle hooks ───────────────────────────────────────────────────────

    protected static function booted(): void
    {
        static::creating(function (Role $role) {
            if (empty($role->role_id)) {
                $role->role_id = (static::max('role_id') ?? 0) + 1;
            }
            if (empty($role->role_key)) {
                $rawName      = $role->attributes['role_name'] ?? $role->attributes['name'] ?? 'role';
                $role->role_key = Str::slug($rawName, '_');
            }
        });

        static::saving(function (Role $role) {
            $table = $role->getTable();
            if (Schema::hasColumn($table, 'name') && empty($role->attributes['name'])) {
                $role->attributes['name'] = $role->getNameAttribute()
                    ?? $role->attributes['role_name']
                    ?? null;
            }
            foreach (['name', 'role_name', 'role_key'] as $column) {
                if (!Schema::hasColumn($table, $column)) {
                    unset($role->attributes[$column]);
                }
            }
        });
    }

    // ── Accessors / Mutators ──────────────────────────────────────────────────

    public function getNameAttribute(): ?string
    {
        $key  = $this->attributes['role_key'] ?? null;
        $name = $this->attributes['role_name'] ?? $this->attributes['name'] ?? null;

        $lookup = $key ?? $name;
        if ($lookup) {
            $normalized = strtolower(trim($lookup));
            return self::DISPLAY_NAME_MAP[$normalized] ?? null;
        }

        return $name;
    }

    public function setNameAttribute(?string $value): void
    {
        $this->attributes['role_name'] = $value;
    }

    public function getRoleNameAttribute(): ?string
    {
        return $this->getNameAttribute();
    }

    public function setRoleNameAttribute(?string $value): void
    {
        $this->attributes['role_name'] = $value;
    }

    // ── Relationships ─────────────────────────────────────────────────────────

    private static bool $safeTrackRolesEnsured = false;

    public static function ensureSafeTrackRoles(): void
    {
        if (static::$safeTrackRolesEnsured) {
            return;
        }

        $defaults = [
            'super_admin'        => 'Super Admin',
            'captain'            => 'Captain',
            'encoder'            => 'Encoder',
            'household_resident' => 'Household Resident',
        ];

        $existingRoles = static::query()->get()->map(function ($r) {
            return [
                'key'  => strtolower((string) ($r->role_key ?? '')),
                'name' => strtolower((string) ($r->attributes['role_name'] ?? $r->attributes['name'] ?? '')),
            ];
        });

        foreach ($defaults as $key => $label) {
            $alreadyExists = $existingRoles->contains(function ($item) use ($key, $label) {
                return $item['key'] === $key || $item['name'] === strtolower($label);
            });
            if (!$alreadyExists) {
                static::create(['role_key' => $key, 'role_name' => $label]);
            }
        }
        static::$safeTrackRolesEnsured = true;
    }

    public function users()
    {
        return $this->hasMany(User::class, 'role_id', 'role_id');
    }

    // ── Custom query builder ──────────────────────────────────────────────────

    public function newEloquentBuilder($query): RoleQueryBuilder
    {
        return new RoleQueryBuilder($query);
    }
}
