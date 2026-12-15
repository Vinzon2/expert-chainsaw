<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Region;
use App\Models\Province;
use App\Models\City;
use App\Models\Barangay;
use App\Models\Sitio;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

class LocationSeeder extends Seeder
{
    public function run(): void
    {
        // Single Barangay system setup for Barangay Mambaling, Cebu City
        $data = [
            'Central Visayas (Region VII)' => [
                'Cebu' => [
                    'Cebu City' => [
                        'barangays' => ['Mambaling'],
                    ]
                ],
            ]
        ];

        foreach ($data as $regionName => $provinces) {
            $region = Region::firstOrCreate(
                ['name' => $regionName],
                $this->codeAttributes('regions', $regionName)
            );

            foreach ($provinces as $provinceName => $cities) {
                $province = Province::firstOrCreate(
                    ['name' => $provinceName, 'region_id' => $region->region_id],
                    $this->codeAttributes('provinces', $regionName, $provinceName)
                );

                foreach ($cities as $cityName => $cityDetails) {
                    $city = City::firstOrCreate(
                        ['name' => $cityName, 'province_id' => $province->province_id],
                        $this->codeAttributes('cities', $regionName, $provinceName, $cityName)
                    );

                    foreach ($cityDetails['barangays'] as $barangayName) {
                        $barangay = Barangay::firstOrCreate(
                            ['name' => $barangayName, 'city_id' => $city->city_id],
                            $this->codeAttributes('barangays', $regionName, $provinceName, $cityName, $barangayName)
                        );

                        // Seed the 14 sitios and 50 sample puroks for Barangay Mambaling
                        if ($barangayName === 'Mambaling') {
                            $mambalingSitios = [
                                'Camansi' => 3,
                                'Club' => 4,
                                'Kawayan' => 3,
                                'Kolo' => 4,
                                'Lawis' => 5,
                                'Manga' => 4,
                                'Manggasan' => 3,
                                'Paglaum' => 4,
                                'San' => 3,
                                'Tromar' => 4,
                                'Tupas' => 3,
                                'Viking' => 3,
                                'Ybanez Compounds' => 4,
                                'Larima' => 3,
                            ];

                            foreach ($mambalingSitios as $sitioName => $purokCount) {
                                $sitio = Sitio::firstOrCreate(
                                    ['sitio_name' => $sitioName, 'barangay_id' => $barangay->barangay_id]
                                );

                                for ($p = 1; $p <= $purokCount; $p++) {
                                    DB::table('puroks')->updateOrInsert(
                                        ['sitio_id' => $sitio->sitio_id, 'purok_name' => "Purok " . $p]
                                    );
                                }
                            }
                        }
                    }
                }
            }
        }

        $this->command->info('Barangay Mambaling location hierarchy seeded successfully!');
    }

    private function codeAttributes(string $table, string ...$parts): array
    {
        return Schema::hasColumn($table, 'code')
            ? ['code' => $this->locationCode(...$parts)]
            : [];
    }

    private function locationCode(string ...$parts): string
    {
        $code = collect($parts)
            ->map(fn (string $part) => strtoupper(preg_replace('/[^A-Z0-9]+/i', '-', $part)))
            ->map(fn (string $part) => trim($part, '-'))
            ->implode('-');

        if (strlen($code) <= 20) {
            return $code;
        }

        return substr($code, 0, 11) . '-' . substr(md5($code), 0, 8);
    }
}
