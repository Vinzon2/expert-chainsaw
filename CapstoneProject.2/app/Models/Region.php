<?php

namespace App\Models;

use App\Models\Builders\LocationQueryBuilder;
use App\Models\Traits\NormalizesLocationNames;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Region extends Model
{
    use HasFactory, NormalizesLocationNames;

    public $timestamps = false;
    protected $primaryKey = 'region_id';
    public $keyType = 'int';
    public $incrementing = false;

    protected $fillable = ['name', 'code', 'metadata', 'region_id', 'region_name', 'region_code'];

    protected $casts = [
        'metadata' => 'array',
    ];

    public function __construct(array $attributes = [])
    {
        parent::__construct($attributes);
        $this->timestamps = false;
    }

    protected static function booted(): void
    {
        static::creating(function (Region $region) {
            if (empty($region->region_id)) {
                $region->region_id = (static::max('region_id') ?? 0) + 1;
            }
        });
    }

    public function getNameAttribute(): ?string
    {
        return $this->attributes['region_name'] ?? $this->attributes['name'] ?? null;
    }

    public function setNameAttribute($value): void
    {
        $this->attributes['region_name'] = static::normalizeLocationName($value);
    }

    public function getCodeAttribute(): ?string
    {
        return $this->attributes['region_code'] ?? $this->attributes['code'] ?? null;
    }

    public function setCodeAttribute($value): void
    {
        $this->attributes['region_code'] = $value;
    }

    public function provinces(): HasMany
    {
        return $this->hasMany(Province::class, 'region_id', 'region_id')->orderBy('province_name');
    }

    public function newEloquentBuilder($query)
    {
        return new LocationQueryBuilder($query, [
            'name' => 'region_name',
            'code' => 'region_code',
        ], static::class);
    }
}
