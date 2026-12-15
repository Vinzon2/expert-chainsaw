<?php

namespace App\Models;

use App\Models\Builders\LocationQueryBuilder;
use App\Models\Traits\NormalizesLocationNames;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class City extends Model
{
    use HasFactory, NormalizesLocationNames;

    public $timestamps = false;
    protected $primaryKey = 'city_id';
    public $keyType = 'int';
    public $incrementing = false;

    protected $fillable = ['province_id', 'name', 'code', 'metadata', 'city_id'];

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
        static::creating(function (City $city) {
            if (empty($city->city_id)) {
                $city->city_id = (static::max('city_id') ?? 0) + 1;
            }
        });
    }

    public function getNameAttribute(): ?string
    {
        return $this->attributes['city_name'] ?? $this->attributes['name'] ?? null;
    }

    public function setNameAttribute($value): void
    {
        $this->attributes['city_name'] = static::normalizeLocationName($value);
    }

    public function getCodeAttribute(): ?string
    {
        return $this->attributes['city_code'] ?? $this->attributes['code'] ?? null;
    }

    public function setCodeAttribute($value): void
    {
        $this->attributes['city_code'] = $value;
    }

    public function province(): BelongsTo
    {
        return $this->belongsTo(Province::class, 'province_id', 'province_id');
    }

    public function barangays(): HasMany
    {
        return $this->hasMany(Barangay::class, 'city_id', 'city_id')->orderBy('barangay_name');
    }

    public function newEloquentBuilder($query)
    {
        return new LocationQueryBuilder($query, [
            'name' => 'city_name',
            'code' => 'city_code',
        ], static::class);
    }
}
