<?php

namespace App\Models;

use App\Models\Builders\LocationQueryBuilder;
use App\Models\Traits\NormalizesLocationNames;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Sitio extends Model
{
    use HasFactory, NormalizesLocationNames;

    public $timestamps = false;
    protected $primaryKey = 'sitio_id';
    public $keyType = 'int';
    public $incrementing = false;

    protected $fillable = ['barangay_id', 'name', 'code', 'metadata', 'sitio_id', 'sitio_name'];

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
        static::creating(function (Sitio $sitio) {
            if (empty($sitio->sitio_id)) {
                $sitio->sitio_id = (static::max('sitio_id') ?? 0) + 1;
            }
        });
    }

    public function getNameAttribute(): ?string
    {
        return $this->attributes['sitio_name'] ?? $this->attributes['name'] ?? null;
    }

    public function setNameAttribute($value): void
    {
        $this->attributes['sitio_name'] = static::normalizeLocationName($value);
    }

    public function getCodeAttribute(): ?string
    {
        return $this->attributes['sitio_code'] ?? $this->attributes['code'] ?? null;
    }

    public function setCodeAttribute($value): void
    {
        $this->attributes['sitio_code'] = $value;
    }

    public function barangay(): BelongsTo
    {
        return $this->belongsTo(Barangay::class, 'barangay_id', 'barangay_id');
    }

    public function puroks(): HasMany
    {
        return $this->hasMany(Purok::class, 'sitio_id', 'sitio_id')->orderBy('purok_name');
    }

    public function addresses(): HasMany
    {
        return $this->hasMany(Address::class, 'sitio_id', 'sitio_id');
    }

    public function newEloquentBuilder($query)
    {
        return new LocationQueryBuilder($query, [
            'name' => 'sitio_name',
            'code' => 'sitio_code',
        ], static::class);
    }
}
