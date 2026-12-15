<?php
require __DIR__ . '/../vendor/autoload.php';
$app = require_once __DIR__ . '/../bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

foreach (Illuminate\Support\Facades\DB::table('roles')->get() as $r) {
    echo "ID: {$r->role_id} | KEY: " . ($r->role_key ?? 'null') . " | NAME: " . ($r->role_name ?? $r->name ?? 'null') . "\n";
}
