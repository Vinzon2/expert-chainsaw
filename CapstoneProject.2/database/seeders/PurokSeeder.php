<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

/**
 * Portable SafeTrack PurokSeeder for shared_db.
 * Uses pure DB::table() queries so it can be dropped into any group's Laravel project.
 */
class PurokSeeder extends Seeder
{
    public function run(): void
    {
        $barangayId   = SitioSeeder::ensureMambalingBarangayId();
        $sitiosByName = DB::table('sitios')->where('barangay_id', $barangayId)->pluck('sitio_id', 'sitio_name')->all();

        if (count($sitiosByName) < count(SitioSeeder::MAMBALING_SITIOS)) {
            (new SitioSeeder())->run();
            $sitiosByName = DB::table('sitios')->where('barangay_id', $barangayId)->pluck('sitio_id', 'sitio_name')->all();
        }

        $allPuroks    = DB::table('puroks')->get();
        $usedPurokIds = $allPuroks->pluck('purok_id')->flip()->all();
        $maxPurokId   = (int) ($allPuroks->max('purok_id') ?? 0);
        $existingMap  = [];
        foreach ($allPuroks as $p) {
            $existingMap[$p->sitio_id . ':' . $p->purok_name] = true;
        }

        $purokIdCounter = 1;

        foreach (SitioSeeder::MAMBALING_SITIOS as $info) {
            $sitioId = $sitiosByName[$info['name']] ?? null;
            if (!$sitioId) {
                continue;
            }

            for ($num = 1; $num <= $info['puroks']; $num++) {
                $purokName = "Purok {$num}";
                $key       = $sitioId . ':' . $purokName;

                if (!isset($existingMap[$key])) {
                    $idToUse = isset($usedPurokIds[$purokIdCounter]) ? (++$maxPurokId) : $purokIdCounter;
                    $usedPurokIds[$idToUse] = true;
                    if ($idToUse > $maxPurokId) {
                        $maxPurokId = $idToUse;
                    }

                    DB::table('puroks')->insert([
                        'purok_id'   => $idToUse,
                        'sitio_id'   => $sitioId,
                        'purok_name' => $purokName,
                    ]);
                    $existingMap[$key] = true;
                }
                $purokIdCounter++;
            }
        }

        $this->command?->info('PurokSeeder: 50 Barangay Mambaling puroks seeded.');
    }
}
