<?php

use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
| Modular route files partitioned by domain responsibility:
| - routes/web/auth.php      : Authentication, password resets, registration
| - routes/web/household.php : Household portal, location resolvers, member dashboards
| - routes/web/admin.php     : Administrative management, reports, analytics
*/

require __DIR__ . '/web/auth.php';
require __DIR__ . '/web/household.php';
require __DIR__ . '/web/admin.php';

Route::get('/', function () {
    return redirect()->route('login');
});
