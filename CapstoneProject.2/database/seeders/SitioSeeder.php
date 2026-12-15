<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

/**
 * Portable SafeTrack SitioSeeder for shared_db.
 * Uses pure DB::table() queries so it can be dropped into any group's Laravel project.
 */
class SitioSeeder extends Seeder
{
    public const MAMBALING_SITIOS = [
        1  => ['name' => 'Camansi',          'puroks' => 3],
        2  => ['name' => 'Club',             'puroks' => 4],
        3  => ['name' => 'Kawayan',          'puroks' => 3],
        4  => ['name' => 'Kolo',             'puroks' => 4],
        5  => ['name' => 'Lawis',            'puroks' => 5],
        6  => ['name' => 'Manga',            'puroks' => 4],
        7  => ['name' => 'Manggasan',        'puroks' => 3],
        8  => ['name' => 'Paglaum',          'puroks' => 4],
        9  => ['name' => 'San',              'puroks' => 3],
        10 => ['name' => 'Tromar',           'puroks' => 4],
        11 => ['name' => 'Tupas',            'puroks' => 3],
        12 => ['name' => 'Viking',           'puroks' => 3],
        13 => ['name' => 'Ybanez Compounds', 'puroks' => 4],
        14 => ['name' => 'Larima',           'puroks' => 3],
    ];

    public function run(): void
    {
        $barangayId     = self::ensureMambalingBarangayId();
        $existingByName = DB::table('sitios')->where('barangay_id', $barangayId)->pluck('sitio_id', 'sitio_name')->all();
        $usedIds        = DB::table('sitios')->pluck('sitio_id')->flip()->all();
        $maxId          = (int) (DB::table('sitios')->max('sitio_id') ?? 0);

        foreach (self::MAMBALING_SITIOS as $defaultId => $info) {
            if (!isset($existingByName[$info['name']])) {
                $sitioId = isset($usedIds[$defaultId]) ? (++$maxId) : $defaultId;
                $usedIds[$sitioId] = true;
                if ($sitioId > $maxId) {
                    $maxId = $sitioId;
                }

                DB::table('sitios')->insert([
                    'sitio_id'    => $sitioId,
                    'barangay_id' => $barangayId,
                    'sitio_name'  => $info['name'],
                ]);
            }
        }

        $this->command?->info('SitioSeeder: 14 Barangay Mambaling sitios seeded.');
    }

    public static function ensureMambalingBarangayId(): int
    {
        $regionId = DB::table('regions')->where('region_name', 'Central Visayas (Region VII)')->value('region_id');
        if (!$regionId) {
            $regionId = 7;
            DB::table('regions')->insertOrIgnore([
                'region_id'   => $regionId,
                'region_name' => 'Central Visayas (Region VII)',
                'region_code' => '07',
            ]);
        }

        $provinceId = DB::table('provinces')->where('province_name', 'Cebu')->value('province_id');
        if (!$provinceId) {
            $provinceId = 1;
            DB::table('provinces')->insertOrIgnore([
                'province_id'   => $provinceId,
                'region_id'     => $regionId,
                'province_name' => 'Cebu',
                'province_code' => '0722',
            ]);
        }

        $cityId = DB::table('cities')->where('city_name', 'Cebu City')->value('city_id');
        if (!$cityId) {
            $cityId = 17;
            DB::table('cities')->insertOrIgnore([
                'city_id'     => $cityId,
                'province_id' => $provinceId,
                'city_name'   => 'Cebu City',
                'city_code'   => '072217',
            ]);
        }

        $barangayId = DB::table('barangays')->where('barangay_name', 'Mambaling')->value('barangay_id');
        if (!$barangayId) {
            $barangayId = 396;
            DB::table('barangays')->insertOrIgnore([
                'barangay_id'   => $barangayId,
                'city_id'       => $cityId,
                'barangay_name' => 'Mambaling',
                'barangay_code' => '072217047',
            ]);
        }

        if (!DB::table('zipcodes')->where('zipcode', '6000')->exists()) {
            DB::table('zipcodes')->insertOrIgnore([
                'zipcode' => '6000',
                'city_id' => $cityId,
            ]);
        }

        return (int) $barangayId;
    }
}
