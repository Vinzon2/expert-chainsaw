<?php
require 'vendor/autoload.php';
$app = require 'bootstrap/app.php';
$app->make('Illuminate\Contracts\Console\Kernel')->bootstrap();

use App\Models\User;
use App\Models\Role;
use Illuminate\Support\Facades\DB;

echo "=== ALL ROLES IN DB ===\n";
foreach (Role::all() as $r) {
    echo "ID: {$r->role_id}, Key: {$r->role_key}, Role Name: {$r->role_name}, Display Name: {$r->name}\n";
}

echo "\n=== ADMIN / STAFF USERS ===\n";
$users = DB::table('users')->leftJoin('roles', 'users.role_id', '=', 'roles.role_id')
    ->select('users.user_id', 'users.username', 'users.email', 'users.role_id', 'roles.role_key', 'roles.role_name')
    ->whereNotIn('roles.role_key', ['household_resident', 'household', 'evac_personnel', 'rescuer', 'personnel'])
    ->orWhereNull('users.role_id')
    ->get();

foreach ($users as $u) {
    echo "User: {$u->username} ({$u->email}) | role_id: {$u->role_id} | role_key: {$u->role_key} | role_name: {$u->role_name}\n";
}
