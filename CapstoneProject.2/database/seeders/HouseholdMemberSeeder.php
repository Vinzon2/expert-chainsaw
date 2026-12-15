<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

/**
 * Portable SafeTrack HouseholdMemberSeeder for shared_db.
 * Uses pure DB::table() queries so it can be dropped into any group's Laravel project.
 */
class HouseholdMemberSeeder extends Seeder
{
    public const MEMBERS = [
        // [member_id, household_id, first, middle, last, birth_date, sex, gender_id, relation, rel_id, is_head, civil, civil_id, edu, edu_id, occupation, is_pwd, is_pregnant]
        ['HM-0001-1', 'HH-2026-0001', 'Juan',     'Reyes',     'Dela Cruz',   '1961-04-12', 'M', 1, 'Head',       1, 1, 'Married', 2, 'College',     5, 'Carpenter',         0, 0],
        ['HM-0001-2', 'HH-2026-0001', 'Maria',    'Santos',    'Dela Cruz',   '1964-08-25', 'F', 2, 'Spouse',     2, 0, 'Married', 2, 'High School', 3, 'Dressmaker',        0, 0],
        ['HM-0002-1', 'HH-2026-0002', 'Gabriel',  'Tan',       'Reyes',       '1985-11-15', 'M', 1, 'Head',       1, 1, 'Single',  1, 'College',     5, 'Accountant',        1, 0],
        ['HM-0002-2', 'HH-2026-0002', 'Angela',   'Tan',       'Reyes',       '1988-06-10', 'F', 2, 'Sibling',    5, 0, 'Single',  1, 'College',     5, 'Clerk',             0, 0],
        ['HM-0003-1', 'HH-2026-0003', 'Pedro',    'Garcia',    'Padilla',     '1992-05-18', 'M', 1, 'Head',       1, 1, 'Married', 2, 'High School', 3, 'Fisherman',         0, 0],
        ['HM-0003-2', 'HH-2026-0003', 'Fatima',   'Alvarez',   'Padilla',     '1996-09-22', 'F', 2, 'Spouse',     2, 0, 'Married', 2, 'High School', 3, 'Homemaker',         0, 1],
        ['HM-0004-1', 'HH-2026-0004', 'Ana',      'Bautista',  'Torres',      '1989-02-14', 'F', 2, 'Head',       1, 1, 'Single',  1, 'College',     5, 'Teacher',           0, 0],
        ['HM-0004-2', 'HH-2026-0004', 'Lucas',    'Bautista',  'Torres',      '2018-10-05', 'M', 1, 'Child',      3, 0, 'Single',  1, 'Elementary',  2, 'Student',           0, 0],
        ['HM-0005-1', 'HH-2026-0005', 'Renato',   'Lim',       'Navarro',     '1958-03-22', 'M', 1, 'Head',       1, 1, 'Married', 2, 'High School', 3, 'Vendor',            0, 0],
        ['HM-0005-2', 'HH-2026-0005', 'Corazon',  'Lim',       'Navarro',     '1962-11-09', 'F', 2, 'Spouse',     2, 0, 'Married', 2, 'High School', 3, 'Homemaker',         1, 0],
        ['HM-0006-1', 'HH-2026-0006', 'Roberto',  'Dizon',     'Mercado',     '1956-07-30', 'M', 1, 'Head',       1, 1, 'Widowed', 3, 'Elementary',  2, 'Retired',           1, 0],
        ['HM-0006-2', 'HH-2026-0006', 'Jose',     'Santos',    'Mercado',     '1984-03-12', 'M', 1, 'Child',      3, 0, 'Single',  1, 'College',     5, 'Electrician',       0, 0],
        ['HM-0007-1', 'HH-2026-0007', 'Rosa',     'Mendoza',   'Flores',      '1978-12-08', 'F', 2, 'Head',       1, 1, 'Married', 2, 'High School', 3, 'Vendor',            0, 0],
        ['HM-0007-2', 'HH-2026-0007', 'Maya',     'Mendoza',   'Flores',      '2015-04-19', 'F', 2, 'Child',      3, 0, 'Single',  1, 'Elementary',  2, 'Student',           1, 0],
        ['HM-0008-1', 'HH-2026-0008', 'Carlos',   'Aquino',    'Gonzales',    '1995-01-20', 'M', 1, 'Head',       1, 1, 'Married', 2, 'College',     5, 'Driver',            0, 0],
        ['HM-0008-2', 'HH-2026-0008', 'Beatrice', 'Cruz',      'Gonzales',    '1998-07-14', 'F', 2, 'Spouse',     2, 0, 'Married', 2, 'College',     5, 'Online Seller',     0, 1],
        ['HM-0009-1', 'HH-2026-0009', 'Teresa',   'Ramos',     'Del Rosario', '1959-10-02', 'F', 2, 'Head',       1, 1, 'Widowed', 3, 'College',     5, 'Baker',             0, 0],
        ['HM-0009-2', 'HH-2026-0009', 'Joaquin',  'Ramos',     'Del Rosario', '2012-11-28', 'M', 1, 'Grandchild', 6, 0, 'Single',  1, 'High School', 3, 'Student',           0, 0],
        ['HM-0010-1', 'HH-2026-0010', 'Dennis',   'Valderama', 'Santos',      '1987-08-14', 'M', 1, 'Head',       1, 1, 'Married', 2, 'Vocational',  4, 'Plumber',           0, 0],
        ['HM-0010-2', 'HH-2026-0010', 'Carmela',  'Diaz',      'Santos',      '1990-12-03', 'F', 2, 'Spouse',     2, 0, 'Married', 2, 'College',     5, 'Cashier',           0, 0],
        ['HM-0011-1', 'HH-2026-0011', 'Antonio',  'Cruz',      'Salcedo',     '1975-06-19', 'M', 1, 'Head',       1, 1, 'Married', 2, 'College',     5, 'Security Guard',    1, 0],
        ['HM-0011-2', 'HH-2026-0011', 'Luisa',    'Perez',     'Salcedo',     '1977-04-25', 'F', 2, 'Spouse',     2, 0, 'Married', 2, 'College',     5, 'Cook',              0, 0],
        ['HM-0012-1', 'HH-2026-0012', 'Marites',  'Gomez',     'Castro',      '1994-02-11', 'F', 2, 'Head',       1, 1, 'Single',  1, 'College',     5, 'Call Center Agent', 0, 1],
        ['HM-0012-2', 'HH-2026-0012', 'Joshua',   'Gomez',     'Castro',      '2020-05-16', 'M', 1, 'Child',      3, 0, 'Single',  1, 'Elementary',  2, 'Student',           0, 0],
        ['HM-0013-1', 'HH-2026-0013', 'Luis',     'Castro',    'Villanueva',  '1982-03-24', 'M', 1, 'Head',       1, 1, 'Married', 2, 'College',     5, 'Technician',        1, 0],
        ['HM-0013-2', 'HH-2026-0013', 'Elena',    'Morales',   'Villanueva',  '1985-09-17', 'F', 2, 'Spouse',     2, 0, 'Married', 2, 'College',     5, 'Tailor',            0, 0],
        ['HM-0014-1', 'HH-2026-0014', 'Patricia', 'Santiago',  'Lopez',       '1993-05-18', 'F', 2, 'Head',       1, 1, 'Single',  1, 'College',     5, 'Nurse',             0, 0],
        ['HM-0014-2', 'HH-2026-0014', 'Sofia',    'Santiago',  'Lopez',       '2021-08-30', 'F', 2, 'Child',      3, 0, 'Single',  1, 'Elementary',  2, 'None',              0, 0],
    ];

    public function run(): void
    {
        self::ensureDemographicLookups();
        $occMap = DB::table('occupations')->pluck('occuaption_id', 'occupation_name')->all();
        $maxOcc = (int) (DB::table('occupations')->max('occuaption_id') ?? 0);

        foreach (self::MEMBERS as [$memberId, $hhId, $first, $middle, $last, $dob, $sex, $genderId, $rel, $relId, $isHead, $civil, $civilId, $edu, $eduId, $occName, $pwd, $preg]) {
            if (!isset($occMap[$occName])) {
                $occMap[$occName] = ++$maxOcc;
                DB::table('occupations')->insertOrIgnore(['occuaption_id' => $occMap[$occName], 'occupation_name' => $occName]);
            }

            DB::table('household_members')->updateOrInsert(
                ['member_id' => $memberId],
                [
                    'household_id'       => $hhId,
                    'first_name'         => $first,
                    'middle_name'        => $middle,
                    'last_name'          => $last,
                    'birth_date'         => $dob,
                    'gender_id'          => $genderId,
                    'relationship_id'    => $relId,
                    'is_household_head'  => $isHead,
                    'civil_status_id'    => $civilId,
                    'education_level_id' => $eduId,
                    'occupation'         => (string) $occMap[$occName],
                    'is_pwd'             => $pwd,
                    'is_pregnant'        => $preg,
                    'is_graduate'        => $edu === 'College' ? 1 : 0,
                    'deleted_at'         => null,
                ]
            );

            if ($isHead) {
                DB::table('users')
                    ->where('household_id', $hhId)
                    ->whereNull('member_id')
                    ->update(['member_id' => $memberId]);
            }

            $age = (int) date_diff(date_create($dob), date_create('today'))->y;
            $vulnKeys = [];
            if ($age >= 60) $vulnKeys[] = 'elderly';
            if ($age < 18)  $vulnKeys[] = 'children';
            if ($pwd)       $vulnKeys[] = 'pwd';
            if ($preg)      $vulnKeys[] = 'pregnant';

            foreach ($vulnKeys as $vKey) {
                $vgId = DB::table('vulnerable_groups')->where('vulnerable_group_key', $vKey)->value('vulnerable_group_id');
                if ($vgId) {
                    DB::table('member_vulnerable_groups')->insertOrIgnore([
                        'member_id'           => $memberId,
                        'vulnerable_group_id' => $vgId,
                    ]);
                }
            }
        }

        $this->command?->info('HouseholdMemberSeeder: 28 household members and vulnerability groups seeded.');
    }

    public static function ensureDemographicLookups(): void
    {
        DB::table('vulnerable_groups')->insertOrIgnore([
            ['vulnerable_group_id' => 1, 'vulnerable_group_key' => 'elderly',    'vulnerable_group_label' => 'Elderly'],
            ['vulnerable_group_id' => 2, 'vulnerable_group_key' => 'children',   'vulnerable_group_label' => 'Children'],
            ['vulnerable_group_id' => 3, 'vulnerable_group_key' => 'pwd',        'vulnerable_group_label' => 'PWD'],
            ['vulnerable_group_id' => 4, 'vulnerable_group_key' => 'pregnant',   'vulnerable_group_label' => 'Pregnant Women'],
            ['vulnerable_group_id' => 5, 'vulnerable_group_key' => 'indigenous', 'vulnerable_group_label' => 'Indigenous People'],
        ]);
        DB::table('genders')->insertOrIgnore([
            ['gender_id' => 1, 'gender_key' => 'male',   'gender_label' => 'Male'],
            ['gender_id' => 2, 'gender_key' => 'female', 'gender_label' => 'Female'],
        ]);
        DB::table('relationships')->insertOrIgnore([
            ['relationship_id' => 1, 'relationship_key' => 'head',           'relationship_label' => 'Head of Household'],
            ['relationship_id' => 2, 'relationship_key' => 'spouse',         'relationship_label' => 'Spouse'],
            ['relationship_id' => 3, 'relationship_key' => 'child',          'relationship_label' => 'Child'],
            ['relationship_id' => 4, 'relationship_key' => 'parent',         'relationship_label' => 'Parent'],
            ['relationship_id' => 5, 'relationship_key' => 'sibling',        'relationship_label' => 'Sibling'],
            ['relationship_id' => 6, 'relationship_key' => 'other_relative', 'relationship_label' => 'Other Relative'],
        ]);
        DB::table('civil_statuses')->insertOrIgnore([
            ['status_id' => 1, 'status_key' => 'single',    'status_label' => 'Single'],
            ['status_id' => 2, 'status_key' => 'married',   'status_label' => 'Married'],
            ['status_id' => 3, 'status_key' => 'widowed',   'status_label' => 'Widowed'],
            ['status_id' => 4, 'status_key' => 'separated', 'status_label' => 'Separated'],
        ]);
        DB::table('education_levels')->insertOrIgnore([
            ['education_level_id' => 1, 'education_level_label' => 'No Formal Education'],
            ['education_level_id' => 2, 'education_level_label' => 'Elementary'],
            ['education_level_id' => 3, 'education_level_label' => 'High School'],
            ['education_level_id' => 4, 'education_level_label' => 'Vocational'],
            ['education_level_id' => 5, 'education_level_label' => 'College'],
            ['education_level_id' => 6, 'education_level_label' => 'Post Graduate'],
        ]);
    }
}
