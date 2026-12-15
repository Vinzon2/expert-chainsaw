<?php

namespace App\Models\Traits;

use App\Models\Traits\NormalizesLocationNames;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\ValidationException;

trait AddressPurokSitioResolver
{
    private static ?array $sitiosByIdCache = null;
    private static ?array $puroksByIdCache = null;

    private static function ensureLocationLookupCache(): void
    {
        if (self::$sitiosByIdCache === null) {
            try {
                self::$sitiosByIdCache = DB::table('sitios')->pluck('sitio_name', 'sitio_id')->all();
            } catch (\Throwable) {
                self::$sitiosByIdCache = [];
            }
        }
        if (self::$puroksByIdCache === null) {
            try {
                $col = Schema::hasColumn('puroks', 'name') ? 'name' : 'purok_name';
                self::$puroksByIdCache = DB::table('puroks')->pluck($col, 'purok_id')->all();
            } catch (\Throwable) {
                self::$puroksByIdCache = [];
            }
        }
    }

    public static function clearLocationLookupCache(): void
    {
        self::$sitiosByIdCache = null;
        self::$puroksByIdCache = null;
    }

    public function getPurokSitioAttribute(): ?string
    {
        if (!empty($this->attributes['sitio_id']) || !empty($this->attributes['purok_id'])) {
            return $this->resolvePurokSitioFromRelations()
                ?? ($this->attributes['purok_sitio'] ?? null);
        }

        return $this->attributes['purok_sitio'] ?? null;
    }

    public function setPurokSitioAttribute($value): void
    {
        $normalized = NormalizesLocationNames::normalizeLocationName($value);
        $this->attributes['purok_sitio'] = $normalized;

        if (config('database.default') === 'sqlite' || empty($normalized)) {
            if (empty($normalized)) {
                $this->attributes['purok_id'] = null;
                $this->attributes['sitio_id'] = null;
            }
            return;
        }

        if (!empty($this->attributes['sitio_id'])) {
            return;
        }

        $barangayId = $this->attributes['barangay_id'] ?? $this->barangay_id ?? null;
        if ($barangayId) {
            $this->attributes['sitio_id'] = $this->findOrCreateSitio($barangayId, $normalized);
        }
    }

    private function resolvePurokSitioFromRelations(): ?string
    {
        self::ensureLocationLookupCache();
        $parts = [];

        if ($this->sitio_id) {
            $sitioName = self::$sitiosByIdCache[$this->sitio_id]
                ?? DB::table('sitios')->where('sitio_id', $this->sitio_id)->value('sitio_name');
            if ($sitioName) {
                self::$sitiosByIdCache[$this->sitio_id] = $sitioName;
                $parts[] = $sitioName;
            }
        }

        if ($this->purok_id) {
            $purokName = self::$puroksByIdCache[$this->purok_id] ?? null;
            if ($purokName === null) {
                $purokNameColumn = Schema::hasColumn('puroks', 'name') ? 'name' : 'purok_name';
                $purokName = DB::table('puroks')->where('purok_id', $this->purok_id)->value($purokNameColumn);
                if ($purokName) {
                    self::$puroksByIdCache[$this->purok_id] = $purokName;
                }
            }
            if ($purokName) $parts[] = $purokName;
        }

        return count($parts) > 0 ? implode(', ', $parts) : null;
    }

    private function findOrCreateSitio(int $barangayId, string $name): ?int
    {
        $sitio = DB::table('sitios')
            ->where('barangay_id', $barangayId)
            ->where('sitio_name', $name)
            ->first();

        if (!$sitio) {
            throw ValidationException::withMessages([
                'purok_sitio' => 'The selected sitio is invalid. Please select a valid sitio.',
            ]);
        }

        return (int) $sitio->sitio_id;
    }
}
