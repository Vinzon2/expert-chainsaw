<?php

namespace App\Models;

use App\Models\Traits\AddressResolvers;
use App\Models\Traits\NormalizesLocationNames;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasOne;
use Illuminate\Support\Facades\DB;

/**
 * Address Model
 * 
 * Manages physical locations and coordinates for households.
 * 
 * CLEAN CODE DELEGATION STRUCTURE:
 * 1. Geographic Lookup Resolutions: Delegated to Traits\AddressResolvers (handles finding or
 *    creating database IDs for Purok/Sitio/Zipcode on save/update).
 * 2. Custom Primary Key: Uses 'address_id' rather than generic 'id'.
 */
class Address extends Model
{
    use AddressResolvers;

    protected $primaryKey = 'address_id';
    public    $keyType    = 'int';
    public    $incrementing = true;

    protected $fillable = [
        'street', 'purok_sitio', 'house_number', 'zip_code',
        'full_address', 'barangay_id', 'barangay_name',
        'street_address', 'sitio_id', 'purok_id', 'zipcode_id',
    ];

    protected $casts = [
        'barangay_id'    => 'integer',
        'sitio_id'       => 'integer',
        'purok_id'       => 'integer',
        'zipcode_id'     => 'integer',
    ];

    // ── Lifecycle hooks ───────────────────────────────────────────────────────

    protected static function booted(): void
    {
        static::creating(function (Address $address) {
            if (empty($address->address_id) && config('database.default') === 'sqlite') {
                try {
                    $address->address_id = (DB::table('addresses')->max('address_id') ?? 0) + 1;
                } catch (\Throwable) {
                    $address->address_id = random_int(100000, 999999);
                }
            }
        });

        static::saving(function (Address $address) {
            if (config('database.default') === 'sqlite') {
                return;
            }
            $attrs = $address->getAttributes();
            if (empty($attrs['sitio_id']) && !empty($attrs['purok_sitio']) && !empty($attrs['barangay_id'])) {
                $normalized        = NormalizesLocationNames::normalizeLocationName($attrs['purok_sitio']);
                $address->sitio_id = $address->findOrCreateSitio((int) $attrs['barangay_id'], $normalized);
            }
            unset(
                $address->attributes['street_address'],
                $address->attributes['barangay_name'],
                $address->attributes['purok_sitio'],
                $address->attributes['zip_code'],
                $address->attributes['full_address']
            );
        });

        static::deleting(function (Address $address) {
            if (config('database.default') === 'sqlite') {
                return;
            }
            $address->cleanupTestSitio();
            $address->cleanupTestPurok();
        });
    }

    // ── Relationships ─────────────────────────────────────────────────────────

    public function barangay(): BelongsTo
    {
        return $this->belongsTo(Barangay::class, 'barangay_id', 'barangay_id');
    }

    public function sitio(): BelongsTo
    {
        return $this->belongsTo(Sitio::class, 'sitio_id', 'sitio_id');
    }

    public function purok(): BelongsTo
    {
        return $this->belongsTo(Purok::class, 'purok_id', 'purok_id');
    }

    public function household(): HasOne
    {
        return $this->hasOne(Household::class, 'address_id', 'address_id');
    }

    // ── Private cleanup helpers ───────────────────────────────────────────────

    private function cleanupTestSitio(): void
    {
        if ($this->sitio_id) {
            try {
                DB::table('sitios')
                    ->where('sitio_id', $this->sitio_id)
                    ->where('sitio_name', 'like', 'Purok Test%')
                    ->delete();
            } catch (\Throwable) {}
        }
    }

    private function cleanupTestPurok(): void
    {
        if ($this->purok_id) {
            try {
                DB::table('puroks')
                    ->where('purok_id', $this->purok_id)
                    ->where('purok_name', 'like', 'Purok Test%')
                    ->delete();
            } catch (\Throwable) {}
        }
    }
}
