<?php

use App\Http\Controllers\AccountController;
use App\Http\Controllers\CSVUploadController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\HouseholdController;
use App\Http\Controllers\LocationController;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Authenticated User & Household Portal Routes
|--------------------------------------------------------------------------
*/

Route::middleware('auth')->group(function () {
    Route::get('/dashboard', function () {
        $role = auth()->user()->normalizedRole();
        if ($role === 'household') {
            return redirect()->route('household.dashboard');
        }
        if (in_array($role, ['admin', 'super admin', 'head', 'encoder', 'captain'], true)) {
            return redirect()->route('admin.dashboard');
        }
        auth()->logout();
        request()->session()->invalidate();
        request()->session()->regenerateToken();
        return redirect()->route('login')->with('error', 'Your account has an unassigned or invalid role.');
    })->name('dashboard');

    Route::middleware(['role:Household'])->prefix('household')->name('household.')->group(function () {
        Route::get('/dashboard', [App\Http\Controllers\Household\DashboardController::class, 'index'])->name('dashboard');
    });

    Route::post('/analytics/update', [DashboardController::class, 'updateAnalytics'])
        ->name('analytics.update')
        ->middleware('role:Captain');

    Route::resource('households', HouseholdController::class)
        ->middleware('role:Captain|Encoder');

    Route::get('csv/upload', [CSVUploadController::class, 'uploadForm'])->name('csv.upload');
    Route::post('csv/upload', [CSVUploadController::class, 'upload'])->name('csv.upload.process');

    Route::get('accounts', [AccountController::class, 'index'])
        ->name('accounts.index')
        ->middleware('role:Captain');

    Route::prefix('locations')->name('locations.')->group(function () {
        Route::get('/regions', [LocationController::class, 'regions'])->name('regions');
        Route::get('/provinces/{regionId}', [LocationController::class, 'provinces'])->name('provinces');
        Route::get('/cities/{provinceId}', [LocationController::class, 'cities'])->name('cities');
        Route::get('/barangays/{cityId}', [LocationController::class, 'barangays'])->name('barangays');
        Route::get('/sitios/{barangayId}', [LocationController::class, 'sitios'])->name('sitios');
        Route::get('/puroks/{sitioId}', [LocationController::class, 'puroks'])->name('puroks');
    });
});

