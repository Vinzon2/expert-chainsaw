<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Http\Controllers\Admin\Traits\AdminDashboardMetricsTrait;

class AdminDashboardController extends Controller
{
    use AdminDashboardMetricsTrait;

    public function index()
    {
        return view('admin.dashboard', $this->getDashboardMetrics());
    }
}
