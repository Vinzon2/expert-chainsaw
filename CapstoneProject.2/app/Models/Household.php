<?php

namespace App\Models;

use App\Models\Traits\HouseholdVulnerabilityTrait;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\HasOne;
use Illuminate\Database\Eloquent\SoftDeletes;

class Household extends Model
{
    use SoftDeletes, HouseholdVulnerabilityTrait;

    protected $primaryKey = 'household_id';
    public $incrementing = false;
    protected $keyType = 'string';

    protected $fillable = [
        'household_id',
        'household_name',
        'email',
        'address_id',
        'contact_number',
        'emergency_contact',
        'created_by',
    ];

    protected $casts = [
        'address_id'   => 'integer',
        'created_by'   => 'string',
    ];

    protected $appends = [
        'household_code',
        'member_count',
        'population',
        'vulnerable_count',
        'vulnerability_score',
        'vulnerability_badge',
    ];

    protected static function booted(): void
    {
        static::addGlobalScope('hhPrefixOnly', function ($builder) {
            $builder->where($builder->getModel()->getTable() . '.household_id', 'like', 'HH%');
        });

        static::creating(function (Household $household) {
            if (empty($household->household_id) || str_starts_with(strtoupper($household->household_id), 'NHH') || !str_starts_with(strtoupper($household->household_id), 'HH')) {
                $household->household_id = static::generateHouseholdId();
            }
        });

        static::saving(function (Household $household) {
            unset(
                $household->attributes['household_code'],
                $household->attributes['household_number'],
                $household->attributes['member_count']
            );
        });
    }

    public function getHouseholdCodeAttribute(): string
    {
        return (string) ($this->attributes['household_id'] ?? '');
    }

    public function setHouseholdCodeAttribute($value): void
    {
    }

    public function getHouseholdNumberAttribute(): string
    {
        return (string) ($this->attributes['household_id'] ?? '');
    }

    public function getMemberCountAttribute(): int
    {
        if (array_key_exists('members_count', $this->attributes)) {
            return (int) $this->attributes['members_count'];
        }
        if ($this->relationLoaded('members')) {
            return $this->getRelation('members')->count();
        }
        return $this->exists ? $this->members()->count() : 0;
    }

    public function setMemberCountAttribute($value): void
    {
    }

    public static function generateHouseholdId(): string
    {
        $year = date('Y');
        do {
            $num = random_int(1000, 9999);
            $id = "HH-{$year}-{$num}";
        } while (static::withTrashed()->withoutGlobalScopes()->where('household_id', $id)->exists());

        return $id;
    }

    public function newEloquentBuilder($query)
    {
        return new class($query) extends \Illuminate\Database\Eloquent\Builder {
            public function where($column, $operator = null, $value = null, $boolean = 'and')
            {
                if ($column === 'household_code') {
                    $column = 'household_id';
                }
                return parent::where($column, $operator, $value, $boolean);
            }
        };
    }

    public function resolveRouteBinding($value, $field = null)
    {
        return static::withoutGlobalScope('hhPrefixOnly')
            ->where($field ?? $this->getRouteKeyName(), $value)
            ->first();
    }

    public function address(): BelongsTo
    {
        return $this->belongsTo(Address::class, 'address_id', 'address_id');
    }

    public function members(): HasMany
    {
        return $this->hasMany(Member::class, 'household_id', 'household_id')
            ->orderBy('last_name', 'asc')
            ->orderBy('first_name', 'asc');
    }

    public function user(): HasOne
    {
        return $this->hasOne(User::class, 'household_id', 'household_id');
    }

    public function creator(): BelongsTo
    {
        return $this->belongsTo(User::class, 'created_by', 'user_id');
    }
}
