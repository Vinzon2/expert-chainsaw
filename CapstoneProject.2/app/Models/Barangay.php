<?php

namespace App\Models;

use App\Models\Builders\LocationQueryBuilder;
use App\Models\Traits\NormalizesLocationNames;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Barangay extends Model
{
    use HasFactory, NormalizesLocationNames;

    public $timestamps = false;
    protected $primaryKey = 'barangay_id';
    public $keyType = 'int';
    public $incrementing = false;

    protected $fillable = ['city_id', 'name', 'code', 'metadata', 'barangay_id', 'barangay_name', 'barangay_code'];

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
        static::creating(function (Barangay $barangay) {
            if (empty($barangay->barangay_id)) {
                $barangay->barangay_id = (static::max('barangay_id') ?? 0) + 1;
            }
        });
    }

    public static function resolveActive(): ?self
    {
        if ($id = config('app.active_barangay_id', env('ACTIVE_BARANGAY_ID'))) {
            if ($found = static::find($id)) {
                return $found;
            }
        }

        if ($name = config('app.active_barangay_name', env('ACTIVE_BARANGAY_NAME'))) {
            if ($found = static::where('barangay_name', 'like', "%{$name}%")->first()) {
                return $found;
            }
        }

        if ($default = static::where('barangay_name', 'like', '%Mambaling%')->first()) {
            return $default;
        }

        if ($first = static::first()) {
            return $first;
        }

        $region = Region::firstOrCreate(['code' => '07'], ['name' => 'Central Visayas (Region VII)']);
        $province = Province::firstOrCreate(['code' => '0722', 'region_id' => $region->region_id], ['name' => 'Cebu']);
        $city = City::firstOrCreate(['code' => '072217', 'province_id' => $province->province_id], ['name' => 'Cebu City']);

        return static::firstOrCreate(
            ['name' => 'Mambaling', 'city_id' => $city->city_id],
            ['code' => '072217047']
        );
    }

    public function getNameAttribute(): ?string
    {
        return $this->attributes['barangay_name'] ?? $this->attributes['name'] ?? null;
    }

    public function setNameAttribute($value): void
    {
        $this->attributes['barangay_name'] = static::normalizeLocationName($value);
    }

    public function getCodeAttribute(): ?string
    {
        return $this->attributes['barangay_code'] ?? $this->attributes['code'] ?? null;
    }

    public function setCodeAttribute($value): void
    {
        $this->attributes['barangay_code'] = $value;
    }

    public function city(): BelongsTo
    {
        return $this->belongsTo(City::class, 'city_id', 'city_id');
    }

    public function sitios(): HasMany
    {
        return $this->hasMany(Sitio::class, 'barangay_id', 'barangay_id')->orderBy('sitio_name');
    }

    public function addresses(): HasMany
    {
        return $this->hasMany(Address::class, 'barangay_id', 'barangay_id');
    }

    public function analytics(): HasMany
    {
        return $this->hasMany(Analytics::class, 'barangay_id', 'barangay_id');
    }

    public function newEloquentBuilder($query)
    {
        return new LocationQueryBuilder($query, [
            'name' => 'barangay_name',
            'code' => 'barangay_code',
        ], static::class);
    }
}
