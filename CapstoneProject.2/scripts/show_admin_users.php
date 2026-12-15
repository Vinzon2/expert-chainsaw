<?php
require __DIR__ . '/../vendor/autoload.php';
$app = require_once __DIR__ . '/../bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

foreach (Illuminate\Support\Facades\DB::table('users')->whereIn('role_id', [1, 2, 3, 10])->get() as $u) {
    echo "USER: {$u->user_id} | USERNAME: {$u->username} | EMAIL: {$u->email} | ROLE_ID: {$u->role_id}\n";
}
