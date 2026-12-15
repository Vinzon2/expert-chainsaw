<?php

namespace App\Models;

use App\Models\Builders\LocationQueryBuilder;
use App\Models\Traits\NormalizesLocationNames;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Province extends Model
{
    use HasFactory, NormalizesLocationNames;

    public $timestamps = false;
    protected $primaryKey = 'province_id';
    public $keyType = 'int';
    public $incrementing = false;

    protected $fillable = ['region_id', 'name', 'code', 'metadata', 'province_id'];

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
        static::creating(function (Province $province) {
            if (empty($province->province_id)) {
                $province->province_id = (static::max('province_id') ?? 0) + 1;
            }
        });
    }

    public function getNameAttribute(): ?string
    {
        return $this->attributes['province_name'] ?? $this->attributes['name'] ?? null;
    }

    public function setNameAttribute($value): void
    {
        $this->attributes['province_name'] = static::normalizeLocationName($value);
    }

    public function getCodeAttribute(): ?string
    {
        return $this->attributes['province_code'] ?? $this->attributes['code'] ?? null;
    }

    public function setCodeAttribute($value): void
    {
        $this->attributes['province_code'] = $value;
    }

    public function region(): BelongsTo
    {
        return $this->belongsTo(Region::class, 'region_id', 'region_id');
    }

    public function cities(): HasMany
    {
        return $this->hasMany(City::class, 'province_id', 'province_id')->orderBy('city_name');
    }

    public function newEloquentBuilder($query)
    {
        return new LocationQueryBuilder($query, [
            'name' => 'province_name',
            'code' => 'province_code',
        ], static::class);
    }
}
