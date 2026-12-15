@extends('layouts.admin')

@section('page_title', 'SafeTrack Reports')
@section('page_icon')
    <i class="fas fa-file-invoice"></i>
@endsection

@section('content')
<div class="container-fluid px-0">
    <!-- Top Action Bar -->
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-4 pb-3 border-bottom">
        <div>
            <div class="d-flex align-items-center gap-2 mb-1">
                <span class="badge bg-primary-subtle text-primary border border-primary-subtle px-2 py-1" style="font-size: 11px; font-weight: 700; letter-spacing: 0.5px;">
                    BARANGAY REPORT
                </span>
                <span class="text-muted" style="font-size: 12px;">Generated {{ $exportDate->format('M d, Y h:i A') }}</span>
            </div>
            <h4 class="mb-0 fw-bold" style="color: #091e42;">
                Barangay {{ $barangay?->barangay_name ?? 'Mambaling' }}
                @if($barangay?->city)
                    <span class="text-muted fw-normal" style="font-size: 16px;">— {{ $barangay->city->city_name }}</span>
                @endif
            </h4>
        </div>
        <div class="d-flex align-items-center gap-2">
            <a href="{{ route('admin.reports.safetrack-pdf', ['barangay_id' => $barangayId]) }}" class="btn btn-primary btn-sm d-flex align-items-center gap-2 px-3" style="background: #1a3a5c; border-color: #1a3a5c; border-radius: 6px; font-weight: 600;">
                <i class="fas fa-file-pdf"></i>
                <span>PDF</span>
            </a>
            <a href="{{ route('admin.reports.index') }}" class="btn btn-outline-secondary btn-sm" style="border-radius: 6px;">
                <i class="fas fa-arrow-left"></i>
            </a>
        </div>
    </div>

    <!-- Summary KPI Cards -->
    <div class="row g-3 mb-4">
        <div class="col-sm-6 col-lg-3">
            <div class="card h-100 border-0 shadow-sm" style="border-radius: 8px; border-left: 4px solid #1a3a5c !important; background: #ffffff;">
                <div class="card-body p-3">
                    <div class="d-flex justify-content-between align-items-start mb-2">
                        <span class="text-uppercase text-muted fw-bold" style="font-size: 11px; letter-spacing: 0.5px;">Households</span>
                        <div class="p-2 rounded-circle" style="background: #e8f0fb; color: #1a3a5c;">
                            <i class="fas fa-home fa-sm"></i>
                        </div>
                    </div>
                    <div class="h3 fw-bold mb-0" style="color: #091e42;">{{ number_format($totalHouseholds) }}</div>
                    <small class="text-muted" style="font-size: 11px;">In this barangay</small>
                </div>
            </div>
        </div>

        <div class="col-sm-6 col-lg-3">
            <div class="card h-100 border-0 shadow-sm" style="border-radius: 8px; border-left: 4px solid #159962 !important; background: #ffffff;">
                <div class="card-body p-3">
                    <div class="d-flex justify-content-between align-items-start mb-2">
                        <span class="text-uppercase text-muted fw-bold" style="font-size: 11px; letter-spacing: 0.5px;">Residents</span>
                        <div class="p-2 rounded-circle" style="background: #e8f7f0; color: #159962;">
                            <i class="fas fa-users fa-sm"></i>
                        </div>
                    </div>
                    <div class="h3 fw-bold mb-0" style="color: #091e42;">{{ number_format($totalMembers) }}</div>
                    <small class="text-muted" style="font-size: 11px;">Registered</small>
                </div>
            </div>
        </div>

        <div class="col-sm-6 col-lg-3">
            <div class="card h-100 border-0 shadow-sm" style="border-radius: 8px; border-left: 4px solid #ffab00 !important; background: #ffffff;">
                <div class="card-body p-3">
                    <div class="d-flex justify-content-between align-items-start mb-2">
                        <span class="text-uppercase text-muted fw-bold" style="font-size: 11px; letter-spacing: 0.5px;">Vulnerable residents</span>
                        <div class="p-2 rounded-circle" style="background: #fff0b3; color: #172b4d;">
                            <i class="fas fa-shield-alt fa-sm"></i>
                        </div>
                    </div>
                    <div class="h3 fw-bold mb-0" style="color: #091e42;">{{ number_format($vulnerableCount) }}</div>
                    <small class="text-muted" style="font-size: 11px;">Children, seniors, PWDs & pregnant</small>
                </div>
            </div>
        </div>

        <div class="col-sm-6 col-lg-3">
            <div class="card h-100 border-0 shadow-sm" style="border-radius: 8px; border-left: 4px solid #159962 !important; background: #ffffff;">
                <div class="card-body p-3">
                    <div class="d-flex justify-content-between align-items-start mb-2">
                        <span class="text-uppercase text-muted fw-bold" style="font-size: 11px; letter-spacing: 0.5px;">Vulnerability Percentage</span>
                        <div class="p-2 rounded-circle" style="background: #e8f7f0; color: #159962;">
                            <i class="fas fa-percentage fa-sm"></i>
                        </div>
                    </div>
                    <div class="h3 fw-bold mb-0" style="color: #091e42;">{{ number_format($vulnerabilityRatio, 1) }}%</div>
                    <small class="text-muted" style="font-size: 11px;">Of residents</small>
                </div>
            </div>
        </div>
    </div>

    <!-- Demographics & Vulnerability Breakdown -->
    <div class="row g-3 mb-4">
        <div class="col-lg-6">
            <div class="card border-0 shadow-sm h-100" style="border-radius: 8px; background: #ffffff;">
                <div class="card-header bg-transparent border-0 pt-3 px-3 pb-2">
                    <h6 class="fw-bold mb-0" style="color: #172b4d;">
                        <i class="fas fa-layer-group text-primary me-2"></i> Vulnerability by group
                    </h6>
                </div>
                <div class="card-body p-3">
                    <div class="row g-2">
                        @foreach($vulnerabilityBreakdown as $group)
                            <div class="col-6">
                                <div class="p-3 border rounded bg-light">
                                    <div class="text-muted small fw-semibold">{{ $group['label'] }}</div>
                                    <div class="h4 fw-bold mb-0 text-dark">{{ number_format($group['count']) }}</div>
                                    <small class="text-muted">{{ number_format($group['percentage'], 1) }}% of population</small>
                                </div>
                            </div>
                        @endforeach
                    </div>
                </div>
            </div>
        </div>

        <div class="col-lg-6">
            <div class="card border-0 shadow-sm h-100" style="border-radius: 8px; background: #ffffff;">
                <div class="card-header bg-transparent border-0 pt-3 px-3 pb-2">
                    <h6 class="fw-bold mb-0" style="color: #172b4d;">
                        <i class="fas fa-map-marked-alt text-primary me-2"></i> Vulnerability by sitio
                    </h6>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive" style="max-height: 280px; overflow-y: auto;">
                        <table class="table table-hover align-middle mb-0" style="font-size: 13px;">
                            <thead class="table-light sticky-top">
                                <tr>
                                    <th class="ps-3">Sitio / Purok</th>
                                    <th class="text-center">Households</th>
                                    <th class="text-center">Population</th>
                                    <th class="text-center">Vulnerable</th>
                                    <th class="pe-3 text-end">Vulnerability Percentage</th>
                                </tr>
                            </thead>
                            <tbody>
                                @forelse($sitios as $sitio)
                                    <tr>
                                        <td class="ps-3 fw-semibold text-dark">{{ $sitio->sitio_name }}</td>
                                        <td class="text-center">{{ $sitio->household_count }}</td>
                                        <td class="text-center">{{ $sitio->population }}</td>
                                        <td class="text-center">
                                            <span class="badge bg-warning-subtle text-warning-emphasis border border-warning-subtle">
                                                {{ $sitio->vulnerable_count }}
                                            </span>
                                        </td>
                                        <td class="pe-3 text-end fw-bold {{ $sitio->vulnerability_ratio_percent >= 50 ? 'text-danger' : ($sitio->vulnerability_ratio_percent >= 25 ? 'text-warning' : 'text-success') }}">
                                            {{ number_format($sitio->vulnerability_ratio_percent, 1) }}%
                                        </td>
                                    </tr>
                                @empty
                                    <tr>
                                        <td colspan="5" class="text-center py-4 text-muted">No sitio records available.</td>
                                    </tr>
                                @endforelse
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Household list for selected barangay -->
    <div class="card border-0 shadow-sm" style="border-radius: 8px; background: #ffffff;">
        <div class="card-header bg-transparent border-bottom pt-3 px-3 pb-3 d-flex justify-content-between align-items-center">
            <div>
                <h6 class="fw-bold mb-1" style="color: #172b4d;">
                    <i class="fas fa-list-ol text-primary me-2"></i> Households ({{ $households->count() }})
                </h6>
                <small class="text-muted">Registered in {{ $barangay?->barangay_name ?? 'Mambaling' }}</small>
            </div>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0" style="font-size: 13px;">
                    <thead class="table-light">
                        <tr>
                            <th class="ps-3" style="width: 140px;">Household ID</th>
                            <th>Household Name</th>
                            <th>Sitio / Street</th>
                            <th class="text-center">Members</th>
                            <th class="text-center">Vulnerable</th>
                            <th class="text-center">Head of Household</th>
                            <th class="pe-3 text-end">Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        @forelse($households as $hh)
                            @php
                                $head = $hh->members->first(fn($m) => $m->is_household_head || strtolower($m->relation ?? '') === 'head');
                                $vulnCount = $hh->members->filter(fn($m) => $m->is_pwd || $m->is_pregnant || ($m->age !== null && ($m->age < 18 || $m->age >= 60)))->count();
                            @endphp
                            <tr>
                                <td class="ps-3">
                                    <span class="badge bg-secondary-subtle text-secondary-emphasis border border-secondary-subtle font-monospace fw-semibold">
                                        {{ $hh->household_id }}
                                    </span>
                                </td>
                                <td class="fw-semibold text-dark">
                                    {{ $hh->household_name }}
                                </td>
                                <td class="text-muted">
                                    <i class="fas fa-map-marker-alt text-danger me-1"></i>
                                    {{ $hh->address?->sitio?->sitio_name ?: ($hh->address?->purok_sitio ?: 'N/A') }}
                                    @if($hh->address?->street)
                                        , {{ $hh->address->street }}
                                    @endif
                                </td>
                                <td class="text-center fw-bold">{{ $hh->members->count() }}</td>
                                <td class="text-center">
                                    @if($vulnCount > 0)
                                        <span class="badge bg-warning-subtle text-warning-emphasis border border-warning-subtle">
                                            {{ $vulnCount }}
                                        </span>
                                    @else
                                        <span class="text-muted">0</span>
                                    @endif
                                </td>
                                <td class="text-center">
                                    {{ $head ? ($head->first_name . ' ' . $head->last_name) : '—' }}
                                </td>
                                <td class="pe-3 text-end">
                                    <a href="{{ route('admin.households.show', $hh->household_id) }}" class="btn btn-outline-primary btn-sm py-0 px-2" style="font-size: 11px;">
                                        View
                                    </a>
                                </td>
                            </tr>
                        @empty
                            <tr>
                                <td colspan="7" class="text-center py-5 text-muted">
                                    <i class="fas fa-home fa-2x mb-2 d-block text-secondary"></i>
                                    No households registered for Barangay {{ $barangay?->barangay_name ?? 'Mambaling' }}.
                                </td>
                            </tr>
                        @endforelse
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
@endsection
