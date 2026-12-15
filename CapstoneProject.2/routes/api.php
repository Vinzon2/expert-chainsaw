<?php

use App\Http\Controllers\API\AuthController;
use App\Http\Controllers\API\HouseholdController;
use App\Http\Controllers\API\MemberController;
use App\Http\Controllers\API\ReportController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

// Public routes
Route::post('login', [AuthController::class, 'login']);

// Common authenticated routes (Household residents and staff)
Route::middleware(['auth:sanctum'])->group(function () {
    Route::post('logout', [AuthController::class, 'logout']);
    Route::post('change-password', [AuthController::class, 'changePassword']);

    Route::get('user', function (Request $request) {
        return response()->json(['status' => 'success', 'data' => $request->user()]);
    });

    // Mobile Profile Selection endpoint: fetches family member roster for current household
    Route::get('household/profiles', function (Request $request) {
        $user = $request->user();
        if (!$user || empty($user->household_id)) {
            return response()->json(['status' => 'error', 'message' => 'No household linked to this account.'], 404);
        }
        $household = \App\Models\Household::with('members')->where('household_id', $user->household_id)->first();
        return response()->json([
            'status'    => 'success',
            'household' => [
                'household_id'   => $household?->household_id,
                'household_name' => $household?->household_name,
                'member_count'   => $household?->member_count,
            ],
            'profiles'  => $household?->members ?? [],
        ]);
    })->name('api.household.profiles');
});

// Protected administrative routes (Captain and Encoder only)
Route::middleware(['auth:sanctum', 'role:Captain|Encoder'])->group(function () {
    Route::post('register', [AuthController::class, 'register']);

    // Household Management - Captain full access, Encoder can create/view (NO delete)
    Route::get('households', [HouseholdController::class, 'index'])->name('api.households.index');
    Route::post('households', [HouseholdController::class, 'store'])->name('api.households.store');
    Route::get('households/{household}', [HouseholdController::class, 'show'])->name('api.households.show');
    Route::put('households/{household}', [HouseholdController::class, 'update'])
        ->middleware('role:Captain')
        ->name('api.households.update');
    // DELETE only for Captain
    Route::delete('households/{household}', [HouseholdController::class, 'destroy'])
        ->middleware('role:Captain');

    Route::post('households/upload-csv', [HouseholdController::class, 'uploadCsv'])
        ->middleware('role:Captain');

    // Member Management - Captain/Encoder can view, Captain can modify
    Route::get('members', [MemberController::class, 'index'])->name('api.members.index');
    Route::post('members', [MemberController::class, 'store'])
        ->middleware('role:Captain')
        ->name('api.members.store');
    Route::get('members/{member}', [MemberController::class, 'show'])->name('api.members.show');
    Route::put('members/{member}', [MemberController::class, 'update'])
        ->middleware('role:Captain')
        ->name('api.members.update');
    Route::delete('members/{member}', [MemberController::class, 'destroy'])
        ->middleware('role:Captain');

    // Reports API - Exposing evacuation, rescue, and logistics subsystems with handshake verification
    Route::get('reports/evacuation', [ReportController::class, 'evacuation'])->name('api.reports.evacuation');
    Route::post('reports/evacuation', [ReportController::class, 'storeEvacuation'])->name('api.reports.evacuation.store');

    Route::get('reports/rescue', [ReportController::class, 'rescue'])->name('api.reports.rescue');
    Route::post('reports/rescue', [ReportController::class, 'storeRescue'])->name('api.reports.rescue.store');

    Route::get('reports/logistics', [ReportController::class, 'logistics'])->name('api.reports.logistics');
    Route::post('reports/logistics', [ReportController::class, 'storeLogistics'])->name('api.reports.logistics.store');

    // Sitio Reference - For internal system users
    Route::get('sitios', function () {
        $sitios = \App\Models\Sitio::orderBy('sitio_id')->get()->map(function ($sitio) {
            $puroks = \Illuminate\Support\Facades\DB::table('puroks')
                ->where('sitio_id', $sitio->sitio_id)
                ->orderBy('purok_id')
                ->get(['purok_id', 'purok_name']);
            return [
                'sitio_id'    => $sitio->sitio_id,
                'sitio_name'  => $sitio->sitio_name,
                'barangay_id' => $sitio->barangay_id,
                'puroks'      => $puroks,
            ];
        });

        return response()->json([
            'status' => 'success',
            'data'   => $sitios,
        ]);
    })->name('api.sitios.index');
});

// =========================================================================
// Collaborative / External Systems Household API (EvaTrack, DRRM, Rescue)
// Security: Strictly protected by X-API-KEY authentication and rate limiting (30 req/min).
// External parties cannot access household data without requesting an API Key from administrators.
// =========================================================================
Route::middleware(['external.api.key', 'throttle:30,1'])->group(function () {
    // Standard and v1 prefixes for seamless integration
    foreach (['external', 'v1/external'] as $prefix) {
        Route::prefix($prefix)->group(function () use ($prefix) {
            $namePrefix = str_replace('/', '.', $prefix);

            Route::get('households', [\App\Http\Controllers\API\ExternalHouseholdApiController::class, 'index'])
                ->name("api.{$namePrefix}.households.index");

            Route::get('households/{household}', [\App\Http\Controllers\API\ExternalHouseholdApiController::class, 'show'])
                ->name("api.{$namePrefix}.households.show");

            Route::get('sitios', [\App\Http\Controllers\API\ExternalHouseholdApiController::class, 'sitios'])
                ->name("api.{$namePrefix}.sitios.index");

            Route::get('members', [\App\Http\Controllers\API\ExternalHouseholdApiController::class, 'members'])
                ->name("api.{$namePrefix}.members.index");
        });
    }
});


