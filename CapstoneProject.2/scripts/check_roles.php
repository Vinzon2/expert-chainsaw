<?php
require __DIR__ . '/../vendor/autoload.php';
$app = require_once __DIR__ . '/../bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

echo "ROLES:\n";
foreach (Illuminate\Support\Facades\DB::table('roles')->get() as $r) {
    echo json_encode($r) . "\n";
}

echo "\nUSERS:\n";
foreach (Illuminate\Support\Facades\DB::table('users')->select('user_id', 'username', 'email', 'role_id', 'is_active')->get() as $u) {
    echo json_encode($u) . "\n";
}
