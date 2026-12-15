<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;

/**
 * Portable SafeTrack HouseholdSeeder for shared_db.
 * Uses pure DB::table() queries so it can be dropped into any group's Laravel project.
 */
class HouseholdSeeder extends Seeder
{
    public const HOUSEHOLDS = [
        'HH-2026-0001' => ['name' => 'Dela Cruz Household',   'head' => ['Juan', 'Dela Cruz'],     'email' => 'juandelacruz.hh01@example.com',     'contact' => '09171234501', 'emergency' => '09181234501'],
        'HH-2026-0002' => ['name' => 'Reyes Household',       'head' => ['Gabriel', 'Reyes'],      'email' => 'gabrielreyes.hh02@example.com',     'contact' => '09171234502', 'emergency' => '09181234502'],
        'HH-2026-0003' => ['name' => 'Padilla Household',     'head' => ['Pedro', 'Padilla'],      'email' => 'pedropadilla.hh03@example.com',     'contact' => '09171234503', 'emergency' => '09181234503'],
        'HH-2026-0004' => ['name' => 'Torres Household',      'head' => ['Ana', 'Torres'],         'email' => 'anatorres.hh04@example.com',        'contact' => '09171234504', 'emergency' => '09181234504'],
        'HH-2026-0005' => ['name' => 'Navarro Household',     'head' => ['Renato', 'Navarro'],     'email' => 'renatonavarro.hh05@example.com',    'contact' => '09171234505', 'emergency' => '09181234505'],
        'HH-2026-0006' => ['name' => 'Mercado Household',     'head' => ['Roberto', 'Mercado'],    'email' => 'robertomercado.hh06@example.com',   'contact' => '09171234506', 'emergency' => '09181234506'],
        'HH-2026-0007' => ['name' => 'Flores Household',      'head' => ['Rosa', 'Flores'],        'email' => 'rosaflores.hh07@example.com',       'contact' => '09171234507', 'emergency' => '09181234507'],
        'HH-2026-0008' => ['name' => 'Gonzales Household',    'head' => ['Carlos', 'Gonzales'],    'email' => 'carlosgonzales.hh08@example.com',   'contact' => '09171234508', 'emergency' => '09181234508'],
        'HH-2026-0009' => ['name' => 'Del Rosario Household', 'head' => ['Teresa', 'Del Rosario'], 'email' => 'teresadelrosario.hh08@example.com', 'contact' => '09171234509', 'emergency' => '09181234509'],
        'HH-2026-0010' => ['name' => 'Santos Household',      'head' => ['Dennis', 'Santos'],      'email' => 'dennissantos.hh10@example.com',     'contact' => '09171234510', 'emergency' => '09181234510'],
        'HH-2026-0011' => ['name' => 'Salcedo Household',     'head' => ['Antonio', 'Salcedo'],    'email' => 'antoniosalcedo.hh11@example.com',   'contact' => '09171234511', 'emergency' => '09181234511'],
        'HH-2026-0012' => ['name' => 'Castro Household',      'head' => ['Marites', 'Castro'],     'email' => 'maritescastro.hh12@example.com',    'contact' => '09171234512', 'emergency' => '09181234512'],
        'HH-2026-0013' => ['name' => 'Villanueva Household',  'head' => ['Luis', 'Villanueva'],    'email' => 'luisvillanueva.hh13@example.com',   'contact' => '09171234513', 'emergency' => '09181234513'],
        'HH-2026-0014' => ['name' => 'Lopez Household',       'head' => ['Patricia', 'Lopez'],     'email' => 'patricialopez.hh14@example.com',    'contact' => '09171234514', 'emergency' => '09181234514'],
    ];

    public function run(): void
    {
        $creatorId       = DB::table('users')->where('username', 'superadmin')->value('user_id') ?? DB::table('users')->value('user_id');
        $householdRoleId = $this->resolveHouseholdRoleId();
        $defaultHash     = Hash::make('password123');

        foreach (self::HOUSEHOLDS as $hhId => $info) {
            $addressId = AddressSeeder::resolveOrCreateAddressId($hhId, AddressSeeder::HOUSEHOLD_ADDRESSES[$hhId]);

            DB::table('households')->updateOrInsert(
                ['household_id' => $hhId],
                [
                    'household_name'    => $info['name'],
                    'email'             => $info['email'],
                    'address_id'        => $addressId,
                    'contact_number'    => $info['contact'],
                    'emergency_contact' => $info['emergency'],
                    'created_by'        => $creatorId,
                    'deleted_at'        => null,
                    'updated_at'        => now(),
                    'created_at'        => now(),
                ]
            );

            if ($householdRoleId && !DB::table('users')->where('household_id', $hhId)->exists()) {
                $username = Str::slug($hhId, '_');
                DB::table('users')->insertOrIgnore([
                    'user_id'              => 'USR-' . strtoupper(Str::random(10)),
                    'first_name'           => $info['head'][0],
                    'last_name'            => $info['head'][1],
                    'name'                 => $info['head'][0] . ' ' . $info['head'][1],
                    'username'             => $username,
                    'email'                => $info['email'],
                    'contact_number'       => $info['contact'],
                    'password'             => $defaultHash,
                    'role_id'              => $householdRoleId,
                    'household_id'         => $hhId,
                    'is_active'            => 1,
                    'must_change_password' => 1,
                    'temp_password'        => 'password123',
                    'created_at'           => now(),
                    'updated_at'           => now(),
                ]);
            }
        }

        $this->command?->info('HouseholdSeeder: 14 households and 1:1 accounts seeded.');
    }

    private function resolveHouseholdRoleId(): ?int
    {
        $roleId = DB::table('roles')
            ->whereIn('role_key', ['household_resident', 'household'])
            ->orWhereIn('role_name', ['Household', 'Household Resident'])
            ->value('role_id');

        if (!$roleId) {
            $roleId = ((int) DB::table('roles')->max('role_id')) + 1;
            DB::table('roles')->insertOrIgnore([
                'role_id'   => $roleId,
                'role_key'  => 'household_resident',
                'role_name' => 'Household Resident',
                'name'      => 'Household Resident',
            ]);
        }

        return (int) $roleId;
    }
}
