<?php

namespace Database\Seeders;

use App\Models\Role;
use App\Models\User;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        $this->call([
            RoleSeeder::class,
            SitioSeeder::class,
            PurokSeeder::class,
        ]);

        $superAdminRole = Role::where('role_key', 'super_admin')->firstOrFail();
        $captainRole    = Role::where('role_key', 'captain')->firstOrFail();
        $encoderRole    = Role::where('role_key', 'encoder')->firstOrFail();

        User::updateOrCreate(
            ['username' => 'superadmin'],
            [
                'user_id'              => 'SUP-2026-SUPER1',
                'first_name'           => 'System',
                'last_name'            => 'Administrator',
                'name'                 => 'System Administrator',
                'email'                => 'superadmin@safetrack.com',
                'password'             => bcrypt('password123'),
                'role_id'              => $superAdminRole->role_id,
                'is_active'            => true,
                'must_change_password' => false,
            ]
        );

        User::updateOrCreate(
            ['username' => 'captain'],
            [
                'user_id'              => 'CAP-2026-CAPT01',
                'first_name'           => 'Barangay',
                'last_name'            => 'Captain',
                'name'                 => 'Barangay Captain',
                'email'                => 'captain@safetrack.com',
                'password'             => bcrypt('password123'),
                'role_id'              => $captainRole->role_id,
                'is_active'            => true,
                'must_change_password' => false,
            ]
        );

        User::updateOrCreate(
            ['username' => 'encoder'],
            [
                'user_id'              => 'ENC-2026-ENCD01',
                'first_name'           => 'Data',
                'last_name'            => 'Encoder',
                'name'                 => 'Data Encoder',
                'email'                => 'encoder@safetrack.com',
                'password'             => bcrypt('password123'),
                'role_id'              => $encoderRole->role_id,
                'is_active'            => true,
                'must_change_password' => false,
            ]
        );

        $this->call([
            AddressSeeder::class,
            HouseholdSeeder::class,
            HouseholdMemberSeeder::class,
        ]);
    }
}
