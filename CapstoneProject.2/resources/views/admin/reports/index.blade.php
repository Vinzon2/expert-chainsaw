@extends('layouts.admin')

@section('page_title', 'Reports')
@section('page_icon')
    <i class="fas fa-file-alt"></i>
@endsection

@section('content')
<div class="container-fluid px-0">

    <!-- Reports header -->
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-4 pb-3 border-bottom">
        <div>
            <div class="d-flex align-items-center gap-2 mb-1">
                <span class="badge report-location-badge" style="background-color: #deebff; color: #1a3a5c; font-weight: 600; font-size: 12px; padding: 4px 10px; border-radius: 6px;">
                    <i class="fas fa-map-marker-alt me-1"></i> Barangay {{ $selectedBarangay?->barangay_name ?? 'Mambaling' }}
                </span>
                <span class="text-muted" style="font-size: 12px;">({{ $selectedBarangay?->city?->city_name ?? 'Cebu City' }})</span>
            </div>
            <h5 class="mb-0 fw-bold" style="color: #091e42;">Reports & System Documentation</h5>
            <small class="text-muted">Consolidated reports across SafeTrack, EvaTrack, ResQRoute, and TrackingAid subsystems.</small>
        </div>
        <div class="d-flex align-items-center gap-2">
            <a href="{{ route('admin.reports.safetrack', ['barangay_id' => $selectedBarangayId]) }}" class="btn btn-outline-primary btn-sm d-flex align-items-center gap-2" style="font-weight: 600; border-radius: 6px;">
                <i class="fas fa-file-invoice"></i>
                <span>SafeTrack Report</span>
            </a>
            <a href="{{ route('admin.reports.safetrack-pdf', ['barangay_id' => $selectedBarangayId]) }}" class="btn btn-primary btn-sm d-flex align-items-center gap-2" style="background: #1a3a5c; border-color: #1a3a5c; font-weight: 600; border-radius: 6px;">
                <i class="fas fa-file-pdf"></i>
                <span>Download PDF</span>
            </a>
        </div>
    </div>

    <!-- SafeTrack report -->
    <div class="card border-0 shadow-sm mb-4" style="border-radius: 10px; background: #ffffff; border-top: 4px solid #1a3a5c !important;">
        <div class="card-body p-4">
            <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-3">
                <div>
                    <div class="d-flex align-items-center gap-2 mb-1">
                        <span class="badge bg-success-subtle text-success-emphasis border border-success-subtle px-2 py-0.5" style="font-size: 11px;">
                            <i class="fas fa-check-circle me-1"></i> Current
                        </span>
                    </div>
                    <h5 class="fw-bold mb-1" style="color: #091e42;">SafeTrack Reports</h5>
                    <p class="text-muted mb-0" style="font-size: 13px;">
                        Household and resident summary for <strong>{{ $selectedBarangay?->barangay_name ?? 'Mambaling' }}</strong>.
                    </p>
                </div>
                <div class="d-flex gap-2">
                    <a href="{{ route('admin.reports.safetrack', ['barangay_id' => $selectedBarangayId]) }}" class="btn btn-primary btn-sm px-3" style="background: #1a3a5c; border-color: #1a3a5c; border-radius: 6px; font-weight: 600;">
                        <i class="fas fa-chart-pie me-1"></i> View Report
                    </a>
                    <a href="{{ route('admin.reports.safetrack-pdf', ['barangay_id' => $selectedBarangayId]) }}" class="btn btn-outline-secondary btn-sm px-3" style="border-radius: 6px;">
                        <i class="fas fa-download me-1"></i> Download PDF
                    </a>
                </div>
            </div>

            <!-- SafeTrack Mini Metric Strip -->
            <div class="row g-3 pt-2">
                <div class="col-sm-6 col-lg-3">
                    <div class="p-3 rounded border bg-light">
                        <div class="text-muted text-uppercase fw-bold" style="font-size: 11px;">Households</div>
                        <div class="h4 fw-bold mb-0 text-primary">{{ number_format($safetrackHouseholds) }}</div>
                        <small class="text-muted" style="font-size: 11px;">In this barangay</small>
                    </div>
                </div>
                <div class="col-sm-6 col-lg-3">
                    <div class="p-3 rounded border bg-light">
                        <div class="text-muted text-uppercase fw-bold" style="font-size: 11px;">Residents</div>
                        <div class="h4 fw-bold mb-0 text-success">{{ number_format($safetrackPopulation) }}</div>
                        <small class="text-muted" style="font-size: 11px;">Registered</small>
                    </div>
                </div>
                <div class="col-sm-6 col-lg-3">
                    <div class="p-3 rounded border bg-light">
                        <div class="text-muted text-uppercase fw-bold" style="font-size: 11px;">Vulnerable residents</div>
                        <div class="h4 fw-bold mb-0 text-warning">{{ number_format($vulnerableCount) }}</div>
                        <small class="text-muted" style="font-size: 11px;">Children, seniors, PWDs & pregnant</small>
                    </div>
                </div>
                <div class="col-sm-6 col-lg-3">
                    <div class="p-3 rounded border bg-light">
                        <div class="text-muted text-uppercase fw-bold" style="font-size: 11px;">Vulnerability Percentage</div>
                        <div class="h4 fw-bold mb-0" style="color: #159962;">{{ number_format($vulnerabilityRatio, 1) }}%</div>
                        <small class="text-muted" style="font-size: 11px;">Of residents</small>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Community response reports -->
    <div class="mb-3">
        <h5 class="fw-bold mb-1" style="color: #091e42;">Community Response</h5>
        <p class="text-muted" style="font-size: 13px;">
            Evacuation, rescue, and supply updates.
        </p>
    </div>

    <div class="row g-3 mb-4">
        <!-- Evacuation — EvaTrack -->
        <div class="col-lg-4 col-md-6">
            <div class="card h-100 border-0 shadow-sm" style="border-radius: 10px; background: #ffffff; border-top: 4px solid #1a3a5c !important;">
                <div class="card-body p-4 d-flex flex-column">
                    <div class="d-flex justify-content-between align-items-start mb-3">
                        <div class="p-2 rounded report-subsystem-icon report-subsystem-icon--evacuation" style="background: #e8f0fb; color: #1a3a5c;">
                            <i class="fas fa-building fa-lg"></i>
                        </div>
                        <span class="badge {{ $evacuationConnected ? 'bg-success-subtle text-success-emphasis border border-success-subtle' : 'bg-warning-subtle text-warning-emphasis border border-warning-subtle' }}" style="font-size: 11px;">
                            {{ $evacuationConnected ? 'Available' : 'No data' }}
                        </span>
                    </div>

                    <div class="mb-2">
                        <h5 class="fw-bold mb-1" style="color: #091e42;">Evacuation — EvaTrack</h5>
                    </div>

                    <p class="text-muted flex-grow-1" style="font-size: 13px;">
                        Evacuation centers and household records.
                    </p>

                    <div class="p-2 rounded bg-light border mb-3">
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="text-muted small">Reports</span>
                            <span class="fw-bold font-monospace">{{ $evacuationCount }}</span>
                        </div>
                    </div>

                    <a href="{{ route('admin.reports.evacuation') }}" class="btn btn-outline-primary w-100" style="border-radius: 6px; font-weight: 600;">
                        Open report
                    </a>
                </div>
            </div>
        </div>

        <!-- Rescue Operations — ResQperations -->
        <div class="col-lg-4 col-md-6">
            <div class="card h-100 border-0 shadow-sm" style="border-radius: 10px; background: #ffffff; border-top: 4px solid #1db87e !important;">
                <div class="card-body p-4 d-flex flex-column">
                    <div class="d-flex justify-content-between align-items-start mb-3">
                        <div class="p-2 rounded report-subsystem-icon report-subsystem-icon--rescue" style="background: #e8f7f0; color: #159962;">
                            <i class="fas fa-life-ring fa-lg"></i>
                        </div>
                        <span class="badge {{ $rescueConnected ? 'bg-success-subtle text-success-emphasis border border-success-subtle' : 'bg-warning-subtle text-warning-emphasis border border-warning-subtle' }}" style="font-size: 11px;">
                            {{ $rescueConnected ? 'Available' : 'No data' }}
                        </span>
                    </div>

                    <div class="mb-2">
                        <h5 class="fw-bold mb-1" style="color: #091e42;">Rescue Operations — ResQperations</h5>
                    </div>

                    <p class="text-muted flex-grow-1" style="font-size: 13px;">
                        Rescue missions and responder updates.
                    </p>

                    <div class="p-2 rounded bg-light border mb-3">
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="text-muted small">Reports</span>
                            <span class="fw-bold font-monospace">{{ $rescueCount }}</span>
                        </div>
                    </div>

                    <a href="{{ route('admin.reports.rescue') }}" class="btn btn-outline-success w-100" style="border-radius: 6px; font-weight: 600;">
                        Open report
                    </a>
                </div>
            </div>
        </div>

        <!-- Logistics — TrackingAid -->
        <div class="col-lg-4 col-md-6">
            <div class="card h-100 border-0 shadow-sm" style="border-radius: 10px; background: #ffffff; border-top: 4px solid #1e4a72 !important;">
                <div class="card-body p-4 d-flex flex-column">
                    <div class="d-flex justify-content-between align-items-start mb-3">
                        <div class="p-2 rounded report-subsystem-icon report-subsystem-icon--logistics" style="background: #e8f0fb; color: #1e4a72;">
                            <i class="fas fa-boxes fa-lg"></i>
                        </div>
                        <span class="badge {{ $logisticsConnected ? 'bg-success-subtle text-success-emphasis border border-success-subtle' : 'bg-warning-subtle text-warning-emphasis border border-warning-subtle' }}" style="font-size: 11px;">
                            {{ $logisticsConnected ? 'Available' : 'No data' }}
                        </span>
                    </div>

                    <div class="mb-2">
                        <h5 class="fw-bold mb-1" style="color: #091e42;">Logistics — TrackingAid</h5>
                    </div>

                    <p class="text-muted flex-grow-1" style="font-size: 13px;">
                        Relief supplies and delivery updates.
                    </p>

                    <div class="p-2 rounded bg-light border mb-3">
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="text-muted small">Reports</span>
                            <span class="fw-bold font-monospace">{{ $logisticsCount }}</span>
                        </div>
                    </div>

                    <a href="{{ route('admin.reports.logistics') }}" class="btn btn-outline-primary w-100" style="border-radius: 6px; font-weight: 600;">
                        Open report
                    </a>
                </div>
            </div>
        </div>
    </div>

</div>
@endsection
