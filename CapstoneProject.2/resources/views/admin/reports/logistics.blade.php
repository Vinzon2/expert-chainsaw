@extends('layouts.admin')

@section('page_title', 'Logistics — TrackingAid')
@section('page_icon')
    <i class="fas fa-boxes"></i>
@endsection

@section('content')
<div class="container-fluid px-0">
    <!-- Header -->
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-4 pb-3 border-bottom">
        <div>
            <div class="d-flex align-items-center gap-2 mb-1">
                <span class="badge {{ $connected ? 'bg-success-subtle text-success-emphasis border border-success-subtle' : 'bg-warning-subtle text-warning-emphasis border border-warning-subtle' }}" style="font-size: 11px;">
                    <i class="fas {{ $connected ? 'fa-check-circle' : 'fa-clock' }} me-1"></i>
                    {{ $connected ? 'Available' : 'No data' }}
                </span>
            </div>
            <h4 class="mb-0 fw-bold" style="color: #091e42;">Logistics — TrackingAid</h4>
            <p class="text-muted mb-0" style="font-size: 13px;">
                Relief supplies and delivery updates.
            </p>
        </div>
        <div class="d-flex align-items-center gap-2">
            <form method="POST" action="{{ route('admin.reports.logistics-request') }}">
                @csrf
                <button type="submit" class="btn btn-primary btn-sm" style="border-radius: 6px;">
                    <i class="fas fa-file-circle-plus me-1"></i> Request Report
                </button>
            </form>
            <a href="{{ route('admin.reports.index') }}" class="btn btn-outline-secondary btn-sm" style="border-radius: 6px;">
                <i class="fas fa-arrow-left me-1"></i> Back to Reports
            </a>
        </div>
    </div>

    @include('admin.reports.generated-report-list', ['reportType' => 'logistics'])
</div>
@endsection
