<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

/**
 * Portable SafeTrack AddressSeeder for shared_db.
 * Uses pure DB::table() queries so it can be dropped into any group's Laravel project.
 */
class AddressSeeder extends Seeder
{
    public const HOUSEHOLD_ADDRESSES = [
        'HH-2026-0001' => ['street' => '101 Camansi St',        'sitio' => 'Camansi',          'purok' => 'Purok 1', 'zip' => '6000'],
        'HH-2026-0002' => ['street' => '204 Club Road',         'sitio' => 'Club',             'purok' => 'Purok 2', 'zip' => '6000'],
        'HH-2026-0003' => ['street' => '308 Kawayan Lane',      'sitio' => 'Kawayan',          'purok' => 'Purok 3', 'zip' => '6000'],
        'HH-2026-0004' => ['street' => '412 Kolo Highway',      'sitio' => 'Kolo',             'purok' => 'Purok 1', 'zip' => '6000'],
        'HH-2026-0005' => ['street' => '518 Larima Path',       'sitio' => 'Larima',           'purok' => 'Purok 2', 'zip' => '6000'],
        'HH-2026-0006' => ['street' => '605 Lawis Coastal Rd',  'sitio' => 'Lawis',            'purok' => 'Purok 4', 'zip' => '6000'],
        'HH-2026-0007' => ['street' => '702 Manga Central',     'sitio' => 'Manga',            'purok' => 'Purok 2', 'zip' => '6000'],
        'HH-2026-0008' => ['street' => '810 Manggasan Alley',   'sitio' => 'Manggasan',        'purok' => 'Purok 3', 'zip' => '6000'],
        'HH-2026-0009' => ['street' => '915 Paglaum Ave',       'sitio' => 'Paglaum',          'purok' => 'Purok 1', 'zip' => '6000'],
        'HH-2026-0010' => ['street' => '1012 San Isidro Way',   'sitio' => 'San',              'purok' => 'Purok 2', 'zip' => '6000'],
        'HH-2026-0011' => ['street' => '1105 Tromar Blvd',      'sitio' => 'Tromar',           'purok' => 'Purok 3', 'zip' => '6000'],
        'HH-2026-0012' => ['street' => '1204 Tupas Interior',   'sitio' => 'Tupas',            'purok' => 'Purok 1', 'zip' => '6000'],
        'HH-2026-0013' => ['street' => '1320 Viking Compound',  'sitio' => 'Viking',           'purok' => 'Purok 2', 'zip' => '6000'],
        'HH-2026-0014' => ['street' => '1403 Ybanez Extension', 'sitio' => 'Ybanez Compounds', 'purok' => 'Purok 4', 'zip' => '6000'],
    ];

    public function run(): void
    {
        foreach (self::HOUSEHOLD_ADDRESSES as $hhId => $addrData) {
            self::resolveOrCreateAddressId($hhId, $addrData);
        }

        $this->command?->info('AddressSeeder: 14 household addresses seeded.');
    }

    public static function resolveOrCreateAddressId(string $hhId, array $addrData): int
    {
        $barangayId = SitioSeeder::ensureMambalingBarangayId();
        $sitioId    = DB::table('sitios')
            ->where('barangay_id', $barangayId)
            ->where('sitio_name', $addrData['sitio'])
            ->value('sitio_id');

        if (!$sitioId) {
            (new SitioSeeder())->run();
            (new PurokSeeder())->run();
            $sitioId = DB::table('sitios')
                ->where('barangay_id', $barangayId)
                ->where('sitio_name', $addrData['sitio'])
                ->value('sitio_id');
        }

        $purokId = DB::table('puroks')
            ->where('sitio_id', $sitioId)
            ->where('purok_name', $addrData['purok'])
            ->value('purok_id');

        $zipcodeId = DB::table('zipcodes')
            ->where('zipcode', $addrData['zip'] ?? '6000')
            ->value('zipcode_id');

        $existingId = DB::table('addresses')
            ->where('barangay_id', $barangayId)
            ->where('sitio_id', $sitioId)
            ->where('purok_id', $purokId)
            ->where('street', $addrData['street'])
            ->value('address_id');

        if ($existingId) {
            return (int) $existingId;
        }

        return (int) DB::table('addresses')->insertGetId([
            'barangay_id' => $barangayId,
            'sitio_id'    => $sitioId,
            'purok_id'    => $purokId,
            'zipcode_id'  => $zipcodeId,
            'street'      => $addrData['street'],
            'created_at'  => now(),
            'updated_at'  => now(),
        ]);
    }
}
