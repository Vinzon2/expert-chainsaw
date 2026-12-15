<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Services\Analytics\AnalyticsMetricsBuilder;
use Illuminate\Http\Request;

class AnalyticsAdminController extends Controller
{
    public function __construct(
        protected AnalyticsMetricsBuilder $metricsBuilder
    ) {}

    public function index(Request $request)
    {
        $request->validate([
            'barangay_id'     => ['nullable', 'required_with:barangay_search', 'integer', 'exists:barangays,barangay_id'],
            'barangay_search' => ['nullable', 'string', 'max:150'],
            'sitio_search'    => ['nullable', 'string', 'max:100'],
        ]);

        return view('admin.analytics.index', $this->metricsBuilder->build($request));
    }
}
