<?php

namespace App\Models\Traits;

use App\Models\Traits\NormalizesLocationNames;
use Illuminate\Support\Facades\DB;

trait AddressResolvers
{
    use AddressPurokSitioResolver;

    public function getStreetAttribute(): ?string
    {
        return $this->attributes['street'] ?? $this->attributes['street_address'] ?? null;
    }

    public function setStreetAttribute($value): void
    {
        $this->attributes['street'] = $value;
    }

    public function getHouseNumberAttribute(): ?string
    {
        return config('database.default') === 'sqlite' ? ($this->attributes['house_number'] ?? null) : null;
    }

    public function setHouseNumberAttribute($value): void
    {
        if (config('database.default') === 'sqlite') {
            $this->attributes['house_number'] = $value;
        }
    }

    public function getZipCodeAttribute(): ?string
    {
        if (config('database.default') === 'sqlite') {
            return $this->attributes['zip_code'] ?? null;
        }

        if ($this->zipcode_id) {
            $zip = DB::table('zipcodes')->where('zipcode_id', $this->zipcode_id)->first();
            return $zip ? $zip->zipcode : null;
        }

        return null;
    }

    public function setZipCodeAttribute($value): void
    {
        if (config('database.default') === 'sqlite') {
            $this->attributes['zip_code'] = $value;
            return;
        }

        if (empty($value)) {
            $this->attributes['zipcode_id'] = null;
            return;
        }

        $this->attributes['zipcode_id'] = $this->findOrCreateZipcode($value);
    }

    public function getBarangayNameAttribute(): ?string
    {
        if (config('database.default') === 'sqlite') {
            return $this->attributes['barangay_name'] ?? $this->barangay?->name ?? null;
        }
        return $this->barangay?->name ?? null;
    }

    public function setBarangayNameAttribute($value): void
    {
        if (config('database.default') === 'sqlite') {
            $this->attributes['barangay_name'] = NormalizesLocationNames::normalizeLocationName($value);
        }
    }

    public function getFullAddressAttribute(): ?string
    {
        return $this->getFullLocationAttribute();
    }

    public function getFullLocationAttribute(): ?string
    {
        $parts = [];

        if ($this->purok_sitio) {
            $parts[] = $this->purok_sitio;
        }

        $barangayName = $this->barangay ? $this->barangay->name : ($this->attributes['barangay_name'] ?? null);
        if ($barangayName) {
            $parts[] = $barangayName;
        }

        $city = $this->barangay?->city;
        if ($city)     $parts[] = $city->name;

        $province = $city?->province;
        if ($province) $parts[] = $province->name;

        $region = $province?->region;
        if ($region)   $parts[] = $region->name;

        return implode(' > ', array_reverse($parts)) ?: null;
    }

    private static array $zipcodesCache = [];

    private function findOrCreateZipcode(string $zipcode): ?int
    {
        if (isset(static::$zipcodesCache[$zipcode])) {
            return static::$zipcodesCache[$zipcode];
        }

        $zip = DB::table('zipcodes')->where('zipcode', $zipcode)->first();
        if ($zip) {
            return static::$zipcodesCache[$zipcode] = (int) $zip->zipcode_id;
        }

        try {
            $cityId = $this->barangay?->city_id ?? 7;
            $id = (int) DB::table('zipcodes')->insertGetId([
                'zipcode' => $zipcode,
                'city_id' => $cityId,
            ]);
            return static::$zipcodesCache[$zipcode] = $id;
        } catch (\Throwable) {
            return null;
        }
    }
}
