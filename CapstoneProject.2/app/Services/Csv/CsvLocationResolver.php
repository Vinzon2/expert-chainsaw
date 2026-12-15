<?php

namespace App\Services\Csv;

use App\Models\Barangay;
use App\Models\Purok;
use App\Models\Sitio;
use InvalidArgumentException;

class CsvLocationResolver
{
    private ?array $barangaysCache = null;
    private ?array $sitiosCache    = null;
    private ?array $puroksCache    = null;

    private function ensureLoaded(): void
    {
        if ($this->barangaysCache === null) {
            $this->barangaysCache = Barangay::all()->all();
            $this->sitiosCache    = Sitio::all()->all();
            $this->puroksCache    = Purok::all()->all();
        }
    }

    public function resolveBarangay(string $value, int $rowNumber): ?int
    {
        if (empty($value)) return null;
        $this->ensureLoaded();

        if (is_numeric($value)) {
            $id = (int) $value;
            foreach ($this->barangaysCache as $b) {
                if ((int) $b->barangay_id === $id) {
                    return $id;
                }
            }
        } else {
            $lower = mb_strtolower(trim($value));
            foreach ($this->barangaysCache as $b) {
                if (mb_strtolower(trim((string) $b->barangay_name)) === $lower) {
                    return (int) $b->barangay_id;
                }
            }
        }

        throw new InvalidArgumentException("Row {$rowNumber}: The selected barangay is invalid. Please select a valid barangay.");
    }

    public function resolveSitio(string $value, ?int $barangayId, int $rowNumber): ?Sitio
    {
        $value = trim($value);
        if ($value === '') return null;

        if ($barangayId === null) {
            throw new InvalidArgumentException("Row {$rowNumber}: Please select a valid barangay before selecting a sitio.");
        }

        $this->ensureLoaded();
        $allSitios = array_values(array_filter($this->sitiosCache, fn ($s) => (int) $s->barangay_id === $barangayId));
        $lowerVal  = mb_strtolower($value);
        $clean     = trim(preg_replace('/^sitio\s+/i', '', $value));
        $lowerClean = mb_strtolower($clean);

        foreach ($allSitios as $s) {
            $sLower = mb_strtolower(trim((string) $s->sitio_name));
            if ($sLower === $lowerVal || $sLower === $lowerClean || $sLower === 'sitio ' . $lowerClean) {
                return $s;
            }
        }

        $cleanInput = preg_replace('/[^a-z0-9]/', '', $lowerClean);
        foreach ($allSitios as $s) {
            $sClean = preg_replace('/[^a-z0-9]/', '', preg_replace('/^sitio\s+/i', '', mb_strtolower((string) $s->sitio_name)));
            if ($cleanInput === $sClean) {
                return $s;
            }
        }

        $available = implode(', ', array_map(fn ($s) => $s->sitio_name, $allSitios));
        throw new InvalidArgumentException("Row {$rowNumber}: The selected sitio '{$value}' is invalid. Available: {$available}");
    }

    public function resolvePurok(string $value, ?Sitio $sitio, int $rowNumber): ?Purok
    {
        $value = trim($value);
        if ($value === '') return null;

        if (!$sitio) {
            throw new InvalidArgumentException("Row {$rowNumber}: Please select a valid sitio before selecting a purok.");
        }

        $this->ensureLoaded();
        $allSitioPuroks = array_values(array_filter($this->puroksCache, fn ($p) => (int) $p->sitio_id === (int) $sitio->sitio_id));

        if (is_numeric($value)) {
            $num = (int) $value;
            foreach ($allSitioPuroks as $p) {
                if ((int) $p->purok_id === $num) return $p;
            }
        }

        $lowerVal = mb_strtolower($value);
        foreach ($allSitioPuroks as $p) {
            if (mb_strtolower(trim((string) $p->purok_name)) === $lowerVal) {
                return $p;
            }
        }

        if (preg_match('/\d+/', $value, $matches)) {
            $num = (int) $matches[0];
            foreach ($allSitioPuroks as $p) {
                $pLower = mb_strtolower(trim((string) $p->purok_name));
                if ($pLower === "purok {$num}" || str_contains($pLower, (string) $num)) {
                    return $p;
                }
            }
        }

        $cleanInput = preg_replace('/[^a-z0-9]/', '', $lowerVal);
        foreach ($allSitioPuroks as $p) {
            $cleanName = preg_replace('/[^a-z0-9]/', '', mb_strtolower((string) $p->purok_name));
            if ($cleanInput === $cleanName) {
                return $p;
            }
        }

        $available = implode(', ', array_map(fn ($p) => $p->purok_name, $allSitioPuroks));
        throw new InvalidArgumentException("Row {$rowNumber}: The selected purok '{$value}' is invalid for {$sitio->sitio_name}. Available puroks: " . ($available ?: 'None'));
    }
}
