<?php

use App\Http\Controllers\Admin\AccountAdminController;
use App\Http\Controllers\Admin\AdminDashboardController;
use App\Http\Controllers\Admin\AdminSettingsController;
use App\Http\Controllers\Admin\AdvancedSearchController;
use App\Http\Controllers\Admin\CSVImportDashboardController;
use App\Http\Controllers\Admin\DataExportController;
use App\Http\Controllers\Admin\DeviceTokenAdminController;
use App\Http\Controllers\Admin\HouseholdAdminController;
use App\Http\Controllers\Admin\ReportAdminController;
use App\Http\Controllers\Admin\ResidentAdminController;
use App\Http\Controllers\Admin\SitioPurokAdminController;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Admin Dashboard & Management Routes
|--------------------------------------------------------------------------
*/

Route::middleware(['auth', 'admin'])->prefix('admin')->name('admin.')->group(function () {
    Route::get('/', fn () => redirect()->route('admin.dashboard'))->name('home');
    Route::get('/dashboard', [AdminDashboardController::class, 'index'])->name('dashboard');

    // Household Management
    Route::get('/households', [HouseholdAdminController::class, 'index'])->name('households.index');
    Route::get('/households/create', [HouseholdAdminController::class, 'create'])->name('households.create');
    Route::post('/households', [HouseholdAdminController::class, 'store'])->name('households.store');
    Route::post('/households/{id}/restore', [HouseholdAdminController::class, 'restore'])->name('households.restore');
    Route::get('/households/{household}', [HouseholdAdminController::class, 'show'])->name('households.show')->withTrashed();
    Route::get('/households/{household}/edit', [HouseholdAdminController::class, 'edit'])->name('households.edit');
    Route::put('/households/{household}', [HouseholdAdminController::class, 'update'])->name('households.update');
    Route::delete('/households/{household}', [HouseholdAdminController::class, 'destroy'])
        ->middleware('can:delete,household')->name('households.destroy');
    Route::delete('/households/{id}/force', [HouseholdAdminController::class, 'forceDelete'])
        ->name('households.force-delete')->middleware('role:Super Admin');
    Route::post('/households/{household}/csv-upload', [HouseholdAdminController::class, 'uploadCsv'])->name('households.csv-upload');

    // Dynamic Sitio & Purok Management
    Route::get('/sitios', [SitioPurokAdminController::class, 'index'])->name('sitios.index')->middleware('role:Captain|Encoder');
    Route::post('/sitios', [SitioPurokAdminController::class, 'storeSitio'])->name('sitios.store')->middleware('role:Captain|Encoder');
    Route::put('/sitios/{sitio}', [SitioPurokAdminController::class, 'updateSitio'])->name('sitios.update')->middleware('role:Captain|Encoder');
    Route::delete('/sitios/{sitio}', [SitioPurokAdminController::class, 'destroySitio'])->name('sitios.destroy')->middleware('role:Super Admin');
    Route::post('/sitios/{sitio}/puroks', [SitioPurokAdminController::class, 'storePurok'])->name('sitios.puroks.store')->middleware('role:Captain|Encoder');
    Route::put('/puroks/{purok}', [SitioPurokAdminController::class, 'updatePurok'])->name('puroks.update')->middleware('role:Captain|Encoder');
    Route::delete('/puroks/{purok}', [SitioPurokAdminController::class, 'destroyPurok'])->name('puroks.destroy')->middleware('role:Super Admin');

    // Resident/Member Management
    Route::get('/residents', [ResidentAdminController::class, 'index'])->name('residents.index');
    Route::get('/residents/{household}/create', [ResidentAdminController::class, 'create'])->name('residents.create');
    Route::post('/residents/{household}', [ResidentAdminController::class, 'store'])->name('residents.store');
    Route::get('/residents/{member}/edit', [ResidentAdminController::class, 'edit'])->name('residents.edit');
    Route::put('/residents/{member}', [ResidentAdminController::class, 'update'])->name('residents.update');
    Route::delete('/residents/{member}', [ResidentAdminController::class, 'destroy'])
        ->middleware('can:delete,member')->name('residents.destroy');
    Route::delete('/residents/{id}/force', [ResidentAdminController::class, 'forceDelete'])
        ->name('residents.force-delete')->middleware('role:Super Admin');

    // Account Management — Super Admin ONLY
    Route::middleware('role:Super Admin')->group(function () {
        Route::get('/accounts', [AccountAdminController::class, 'index'])->name('accounts.index');
        Route::get('/accounts/create', [AccountAdminController::class, 'create'])->name('accounts.create');
        Route::post('/accounts', [AccountAdminController::class, 'store'])->name('accounts.store');
        Route::get('/accounts/{user}/edit', [AccountAdminController::class, 'edit'])->name('accounts.edit');
        Route::put('/accounts/{user}', [AccountAdminController::class, 'update'])->name('accounts.update');
        Route::delete('/accounts/{user}', [AccountAdminController::class, 'destroy'])->name('accounts.destroy');
    });

    // Analytics & Reports — Captain and Super Admin only
    Route::get('/analytics', [\App\Http\Controllers\Admin\AnalyticsAdminController::class, 'index'])->name('analytics.index')->middleware('role:Captain');

    Route::middleware('role:Captain')->group(function () {
        Route::get('/reports', [ReportAdminController::class, 'index'])->name('reports.index');
        Route::get('/reports/safetrack', [ReportAdminController::class, 'safetrack'])->name('reports.safetrack');
        Route::get('/reports/safetrack/pdf', [ReportAdminController::class, 'exportSafetrackPdf'])->name('reports.safetrack-pdf');
        Route::get('/reports/evacuation', [ReportAdminController::class, 'evacuation'])->name('reports.evacuation');
        Route::get('/reports/rescue', [ReportAdminController::class, 'rescue'])->name('reports.rescue');
        Route::get('/reports/logistics', [ReportAdminController::class, 'logistics'])->name('reports.logistics');
        Route::post('/reports/evacuation/request', [ReportAdminController::class, 'requestEvacuationPdf'])->name('reports.evacuation-request');
        Route::post('/reports/rescue/request', [ReportAdminController::class, 'requestRescuePdf'])->name('reports.rescue-request');
        Route::post('/reports/logistics/request', [ReportAdminController::class, 'requestLogisticsPdf'])->name('reports.logistics-request');
        Route::get('/reports/generated/{type}/{id}', [ReportAdminController::class, 'downloadGeneratedReport'])->name('reports.generated-download');
        Route::get('/reports/rescue/pdf', [ReportAdminController::class, 'exportRescuePdf'])->name('reports.rescue-pdf');
        Route::post('/reports/rescue/{requestId}/status', [ReportAdminController::class, 'checkRescueReportStatus'])->name('reports.rescue-status');
        Route::get('/reports/rescue/{requestId}/download', [ReportAdminController::class, 'downloadRescueReport'])->name('reports.rescue-download');
        Route::get('/reports/logistics/pdf', [ReportAdminController::class, 'exportLogisticsPdf'])->name('reports.logistics-pdf');
    });

    // Settings & Device Tokens
    Route::get('/settings', [AdminSettingsController::class, 'index'])->name('settings.index');
    Route::post('/settings/password', [AdminSettingsController::class, 'updatePassword'])->name('settings.update-password');
    Route::get('/device-tokens', [DeviceTokenAdminController::class, 'index'])->name('device-tokens.index');
    Route::get('/device-tokens/export/data', [DeviceTokenAdminController::class, 'export'])->name('device-tokens.export');
    Route::get('/device-tokens/{deviceToken}', [DeviceTokenAdminController::class, 'show'])->name('device-tokens.show');
    Route::delete('/device-tokens/{deviceToken}', [DeviceTokenAdminController::class, 'destroy'])->name('device-tokens.destroy');

    // Advanced Search & Data Export
    Route::get('/search', [AdvancedSearchController::class, 'form'])->name('search.form');
    Route::get('/search/results', [AdvancedSearchController::class, 'search'])->name('search.search');
    Route::get('/export/households/excel', [DataExportController::class, 'exportHouseholdsExcel'])->name('export.households-excel');
    Route::get('/export/households/pdf', [DataExportController::class, 'exportHouseholdsPDF'])->name('export.households-pdf');
    Route::get('/export/members/excel', [DataExportController::class, 'exportMembersExcel'])->name('export.members-excel');
    Route::get('/export/members/pdf', [DataExportController::class, 'exportMembersPDF'])->name('export.members-pdf');
    Route::get('/export/analytics', [DataExportController::class, 'exportAnalyticsReport'])->name('export.analytics-report');

    // CSV Import Dashboard
    Route::get('/csv-import', [CSVImportDashboardController::class, 'index'])->name('csv-import.index');
    Route::get('/csv-import/{csvUpload}', [CSVImportDashboardController::class, 'show'])->name('csv-import.show');
    Route::post('/csv-import/{csvUpload}/retry', [CSVImportDashboardController::class, 'retryErrors'])->name('csv-import.retry');
    Route::delete('/csv-import/{csvUpload}', [CSVImportDashboardController::class, 'destroy'])->name('csv-import.destroy');
});
