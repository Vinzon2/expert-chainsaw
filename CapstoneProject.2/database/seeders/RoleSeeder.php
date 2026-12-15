<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Role;

class RoleSeeder extends Seeder
{
    /**
     * Seed roles using role_key values that match Role::DISPLAY_NAME_MAP.
     * The 'name' column will be resolved via getNameAttribute() using DISPLAY_NAME_MAP.
     */
    public function run(): void
    {
        $roles = [
            ['role_key' => 'super_admin',        'role_name' => 'Super Admin'],
            ['role_key' => 'captain',            'role_name' => 'Captain'],
            ['role_key' => 'encoder',            'role_name' => 'Encoder'],
            ['role_key' => 'household_resident', 'role_name' => 'Household Resident'],
        ];

        foreach ($roles as $role) {
            Role::updateOrCreate(
                ['role_key' => $role['role_key']],
                ['role_name' => $role['role_name']]
            );
        }
    }
}
