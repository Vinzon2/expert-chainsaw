<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Purok extends Model
{
    use HasFactory;

    public $timestamps = false;

    protected $primaryKey = 'purok_id';
    public $keyType = 'int';
    public $incrementing = false;

    protected $fillable = ['purok_id', 'purok_name', 'name', 'sitio_id'];

    protected static function booted(): void
    {
        static::creating(function (Purok $purok) {
            if (empty($purok->purok_id)) {
                $purok->purok_id = (static::max('purok_id') ?? 0) + 1;
            }

            $hasName = \Illuminate\Support\Facades\Schema::hasColumn('puroks', 'name');
            $hasPurokName = \Illuminate\Support\Facades\Schema::hasColumn('puroks', 'purok_name');
            $val = $purok->attributes['name'] ?? $purok->attributes['purok_name'] ?? null;

            if ($hasName) {
                $purok->attributes['name'] = $val;
            }
            if ($hasPurokName) {
                $purok->attributes['purok_name'] = $val;
            }
            if (!$hasPurokName && array_key_exists('purok_name', $purok->attributes)) {
                unset($purok->attributes['purok_name']);
            }
            if (!$hasName && array_key_exists('name', $purok->attributes)) {
                unset($purok->attributes['name']);
            }
        });

        static::updating(function (Purok $purok) {
            $hasName = \Illuminate\Support\Facades\Schema::hasColumn('puroks', 'name');
            $hasPurokName = \Illuminate\Support\Facades\Schema::hasColumn('puroks', 'purok_name');
            $val = $purok->attributes['name'] ?? $purok->attributes['purok_name'] ?? null;

            if ($hasName && $val !== null) {
                $purok->attributes['name'] = $val;
            }
            if ($hasPurokName && $val !== null) {
                $purok->attributes['purok_name'] = $val;
            }
            if (!$hasPurokName && array_key_exists('purok_name', $purok->attributes)) {
                unset($purok->attributes['purok_name']);
            }
            if (!$hasName && array_key_exists('name', $purok->attributes)) {
                unset($purok->attributes['name']);
            }
        });
    }

    public function getNameAttribute(): ?string
    {
        return $this->attributes['name'] ?? $this->attributes['purok_name'] ?? null;
    }

    public function getPurokNameAttribute(): ?string
    {
        return $this->attributes['name'] ?? $this->attributes['purok_name'] ?? null;
    }

    public function sitio(): BelongsTo
    {
        return $this->belongsTo(Sitio::class, 'sitio_id', 'sitio_id');
    }

    public function addresses(): HasMany
    {
        return $this->hasMany(Address::class, 'purok_id', 'purok_id');
    }
}
