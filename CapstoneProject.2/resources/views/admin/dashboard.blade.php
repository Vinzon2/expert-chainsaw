@extends('layouts.admin')

@section('page_title', 'Dashboard')
@section('page_icon')
    <i class="fas fa-chart-line"></i>
@endsection

@section('content')
@push('styles')
<style>
    .safet-dashboard .dashboard-overview {
        border-radius: 14px !important;
        border: 1px solid #d7e5e8 !important;
        box-shadow: 0 3px 12px rgba(23,43,77,.06) !important;
        background: linear-gradient(120deg, #e5f0ef 0%, #e9f0f5 72%, #edf2f6 100%) !important;
    }
    .safet-dashboard .dashboard-panel {
        border: 1px solid #d8e0e8 !important;
        border-radius: 12px !important;
        box-shadow: 0 2px 10px rgba(23,43,77,.06) !important;
    }
    .safet-dashboard .dashboard-panel-header {
        background: #f2f5f7 !important;
        border-bottom: 1px solid #dfe5ea !important;
        padding: 16px 20px !important;
    }
    .safet-dashboard .dashboard-actions {
        border: 1px solid #d8e0e8;
        border-radius: 12px !important;
        box-shadow: 0 2px 10px rgba(23,43,77,.06) !important;
    }
    .safet-dashboard .stat-card { min-height: 158px; }
    .safet-dashboard .table thead th { background: #f5f8fb; }
    .safet-dashboard .list-group-item:hover { background: #f7fafc !important; }
    .safet-dashboard .dashboard-overview h6,
    .safet-dashboard .dashboard-actions h6 {
        color: #1a3a5c !important;
        margin-bottom: 6px !important;
    }
    .safet-dashboard .dashboard-overview .overview-caption {
        color: #5e6c84;
        font-size: 13px;
        margin-bottom: 14px;
    }
    .safet-dashboard .dashboard-overview .badge {
        color: #31516b !important;
        background: rgba(255,255,255,.72) !important;
        border: 1px solid #d5e0e5 !important;
        padding: 7px 11px;
        font-weight: 600;
    }
    .safet-dashboard .dashboard-actions {
        background: #f4f7f8 !important;
        border-left: 4px solid #1db87e;
        padding: 20px 22px !important;
    }
    .safet-dashboard .dashboard-actions .btn {
        background: #ffffff !important;
        color: #1a3a5c !important;
        border: 1px solid #d9e1e8 !important;
        box-shadow: none !important;
    }
    .safet-dashboard .dashboard-actions .btn:hover {
        background: #e8f5ef !important;
        border-color: #a9d8c0 !important;
        color: #126c57 !important;
    }
    .safet-dashboard .stat-card {
        min-height: 148px;
        display: block;
        text-decoration: none;
        color: inherit;
        transition: transform 0.18s ease, box-shadow 0.18s ease;
        cursor: pointer;
    }
    .safet-dashboard .stat-card:hover {
        transform: translateY(-3px);
        box-shadow: 0 8px 20px rgba(23,43,77,.13) !important;
        color: inherit;
    }
    .safet-dashboard .stat-card .stat-value {
        font-size: 32px;
        letter-spacing: -.6px;
    }
    .safet-dashboard .clickable-row {
        cursor: pointer;
        transition: background-color 0.15s ease;
    }
    .safet-dashboard .clickable-row:hover {
        background-color: #f0f7ff !important;
    }
    .safet-dashboard .cell-link {
        text-decoration: none;
        color: inherit;
        display: inline-flex;
        align-items: center;
        gap: 6px;
    }
    .safet-dashboard .cell-link:hover {
        text-decoration: underline;
    }
    @media (max-width: 768px) {
        .safet-dashboard .dashboard-actions { padding: 18px !important; }
        .safet-dashboard .dashboard-overview .card-body { padding: 18px !important; }
    }
</style>
@endpush

<div class="safet-dashboard">
<!-- Statistics Cards -->
<div class="row mb-4">
    <div class="col-md-3 col-sm-6 mb-3">
        <a href="{{ route('admin.households.index') }}" class="stat-card primary" title="View all households">
            <div class="stat-icon"><i class="fas fa-home"></i></div>
            <div class="stat-value">{{ $totalHouseholds }}</div>
            <div class="stat-label">Households <i class="fas fa-arrow-right ms-1" style="font-size: 11px; opacity: 0.7;"></i></div>
        </a>
    </div>

    <div class="col-md-3 col-sm-6 mb-3">
        <a href="{{ route('admin.residents.index') }}" class="stat-card info" title="View all residents">
            <div class="stat-icon"><i class="fas fa-users"></i></div>
            <div class="stat-value">{{ $totalPopulation }}</div>
            <div class="stat-label">Residents <i class="fas fa-arrow-right ms-1" style="font-size: 11px; opacity: 0.7;"></i></div>
        </a>
    </div>

    <div class="col-md-3 col-sm-6 mb-3">
        <a href="{{ route('admin.residents.index', ['category' => 'children']) }}" class="stat-card warning" title="View all children (< 18)">
            <div class="stat-icon"><i class="fas fa-child"></i></div>
            <div class="stat-value">{{ $childrenCount }}</div>
            <div class="stat-label">Children (&lt; 18) <i class="fas fa-arrow-right ms-1" style="font-size: 11px; opacity: 0.7;"></i></div>
        </a>
    </div>

    <div class="col-md-3 col-sm-6 mb-3">
        <a href="{{ route('admin.residents.index', ['category' => 'pwd']) }}" class="stat-card danger" title="View all PWDs">
            <div class="stat-icon"><i class="fas fa-wheelchair"></i></div>
            <div class="stat-value">{{ $pwdCount }}</div>
            <div class="stat-label">PWDs <i class="fas fa-arrow-right ms-1" style="font-size: 11px; opacity: 0.7;"></i></div>
        </a>
    </div>
</div>

<!-- Additional Statistics -->
<div class="row mb-4">
    <div class="col-md-3 col-sm-6 mb-3">
        <a href="{{ route('admin.residents.index', ['category' => 'seniors']) }}" class="stat-card success" title="View all seniors (60+)">
            <div class="stat-icon"><i class="fas fa-person-cane"></i></div>
            <div class="stat-value">{{ $seniorsCount }}</div>
            <div class="stat-label">Seniors (60+) <i class="fas fa-arrow-right ms-1" style="font-size: 11px; opacity: 0.7;"></i></div>
        </a>
    </div>
    <div class="col-md-3 col-sm-6 mb-3">
        <a href="{{ route('admin.residents.index', ['category' => 'adults']) }}" class="stat-card purple" title="View all adults (18-59)">
            <div class="stat-icon"><i class="fas fa-user-tie"></i></div>
            <div class="stat-value">{{ $adultsCount }}</div>
            <div class="stat-label">Adults (18-59) <i class="fas fa-arrow-right ms-1" style="font-size: 11px; opacity: 0.7;"></i></div>
        </a>
    </div>
    <div class="col-md-3 col-sm-6 mb-3">
        <a href="{{ route('admin.residents.index', ['category' => 'pregnant']) }}" class="stat-card primary" title="View all pregnant residents">
            <div class="stat-icon"><i class="fas fa-person-pregnant"></i></div>
            <div class="stat-value">{{ $pregnantCount }}</div>
            <div class="stat-label">Pregnant <i class="fas fa-arrow-right ms-1" style="font-size: 11px; opacity: 0.7;"></i></div>
        </a>
    </div>
</div>

<div class="row">
    <!-- Sitio Rankings -->
    <div class="col-lg-6 mb-4">
        <div class="card dashboard-panel" style="background: white; border-radius: 14px; box-shadow: 0 4px 20px rgba(0,0,0,0.08); border: none; overflow: hidden;">
            <div class="card-header dashboard-panel-header d-flex justify-content-between align-items-center" style="background: linear-gradient(135deg,#f0f6ff,#e8f2fb); border-bottom: 2px solid rgba(26,58,92,0.12); padding: 18px 20px;">
                <h6 style="margin: 0; font-weight: 700; color: #1a3a5c;">
                    <i class="fas fa-map-pin me-2" style="color:#1db87e;"></i>Most Vulnerable Sitios
                </h6>
                @if(auth()->user()?->isCaptain() || auth()->user()?->isSuperAdmin())
                    <a href="{{ route('admin.analytics.index') }}" class="btn btn-sm btn-outline-primary" style="font-size: 12px; font-weight: 600;">
                        <i class="fas fa-chart-pie me-1"></i> View Analytics
                    </a>
                @endif
            </div>
            <div class="card-body" style="padding: 20px;">
                @if($sitioRankings->count() > 0)
                    <div class="table-responsive">
                        <table class="table table-sm table-hover" style="background: transparent;">
                            <thead>
                                <tr style="border-bottom: 2px solid rgba(26,58,92,0.12);">
                                    <th style="font-weight: 700; color: #1a3a5c; font-size:12px;">Sitio/Purok</th>
                                    <th style="font-weight: 700; color: #ef4444; text-align: right; font-size:12px;">Vulnerable</th>
                                    <th style="font-weight: 700; color: #1a3a5c; text-align: right; font-size:12px;">Population</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($sitioRankings as $sitio)
                                    @php
                                        $sitioHouseholdUrl = !empty($sitio->sitio_id)
                                            ? route('admin.households.index', ['active_sitio_id' => $sitio->sitio_id])
                                            : route('admin.households.index', ['active_search' => $sitio->purok_sitio]);
                                        $sitioVulnUrl = !empty($sitio->sitio_id)
                                            ? route('admin.residents.index', ['sitio_id' => $sitio->sitio_id, 'category' => 'vulnerable'])
                                            : route('admin.residents.index', ['category' => 'vulnerable']);
                                        $sitioPopUrl = !empty($sitio->sitio_id)
                                            ? route('admin.residents.index', ['sitio_id' => $sitio->sitio_id])
                                            : route('admin.residents.index');

                                        $sitioVulnPuroks = isset($purokVulnerabilityData)
                                            ? $purokVulnerabilityData->filter(function ($p) use ($sitio) {
                                                return (!empty($sitio->sitio_id) && $p['sitio_id'] == $sitio->sitio_id)
                                                    || (!empty($sitio->purok_sitio) && strcasecmp($p['sitio_name'], $sitio->purok_sitio) === 0);
                                            })->values()
                                            : collect();
                                    @endphp
                                    <tr class="clickable-row" onclick="window.location.href='{{ $sitioHouseholdUrl }}'" style="border-bottom: 1px solid #f1f1f1;">
                                        <td style="padding: 12px; color: #1a3a5c; font-weight: 600;">
                                            <a href="{{ $sitioHouseholdUrl }}" class="cell-link" onclick="event.stopPropagation();" title="View households in {{ $sitio->purok_sitio ?? 'this sitio' }}">
                                                <i class="fas fa-location-dot text-muted" style="font-size: 11px;"></i>
                                                {{ $sitio->purok_sitio ?? 'Unknown' }}
                                            </a>
                                            @if($sitioVulnPuroks->isNotEmpty())
                                                <div class="d-flex flex-wrap gap-1 mt-1">
                                                    @foreach($sitioVulnPuroks as $purokItem)
                                                        <button type="button" class="btn btn-xs py-0 px-2 rounded-pill text-decoration-none"
                                                                onclick="event.stopPropagation(); openPurokModal({{ json_encode($purokItem) }})"
                                                                style="font-size: 11px; background: #fee2e2; color: #b91c1c; border: 1px solid #fca5a5;"
                                                                title="Click to view {{ $purokItem['vulnerable_count'] }} vulnerable resident(s) in {{ $purokItem['purok_name'] }}">
                                                            <i class="fas fa-shield-heart me-1"></i>{{ $purokItem['purok_name'] }} ({{ $purokItem['vulnerable_count'] }})
                                                        </button>
                                                    @endforeach
                                                </div>
                                            @endif
                                        </td>
                                        <td style="padding: 12px; text-align: right; font-weight: 600; color: #e74c3c;">
                                            @if($sitioVulnPuroks->isNotEmpty())
                                                @php
                                                    $firstPurokItem = $sitioVulnPuroks->first();
                                                    $sitioModalData = $sitioVulnPuroks->count() === 1
                                                        ? $firstPurokItem
                                                        : [
                                                            'purok_name' => 'All Vulnerable Puroks',
                                                            'sitio_name' => $sitio->purok_sitio,
                                                            'sitio_id'   => $sitio->sitio_id,
                                                            'vulnerable_count' => $sitio->vulnerable_count,
                                                            'seniors_count'    => $sitioVulnPuroks->sum('seniors_count'),
                                                            'pwd_count'        => $sitioVulnPuroks->sum('pwd_count'),
                                                            'pregnant_count'   => $sitioVulnPuroks->sum('pregnant_count'),
                                                            'children_count'   => $sitioVulnPuroks->sum('children_count'),
                                                            'residents'        => $sitioVulnPuroks->pluck('residents')->flatten(1)->all(),
                                                        ];
                                                @endphp
                                                <button type="button" class="btn btn-link p-0 text-decoration-none cell-link justify-content-end"
                                                        onclick="event.stopPropagation(); openPurokModal({{ json_encode($sitioModalData) }})"
                                                        style="color: #e74c3c; font-weight: 700;"
                                                        title="Click to view vulnerable persons in {{ $sitio->purok_sitio }}">
                                                    {{ $sitio->vulnerable_count }}
                                                </button>
                                            @else
                                                <a href="{{ $sitioVulnUrl }}" class="cell-link justify-content-end" onclick="event.stopPropagation();" title="View vulnerable residents in {{ $sitio->purok_sitio ?? 'this sitio' }}">
                                                    {{ $sitio->vulnerable_count }}
                                                </a>
                                            @endif
                                        </td>
                                        <td style="padding: 12px; text-align: right; font-weight: 600; color: #1a3a5c;">
                                            <a href="{{ $sitioPopUrl }}" class="cell-link justify-content-end" onclick="event.stopPropagation();" title="View all residents in {{ $sitio->purok_sitio ?? 'this sitio' }}">
                                                {{ $sitio->member_count }}
                                            </a>
                                        </td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>
                @else
                    <div style="text-align: center; padding: 30px; color: #999;">
                        <i class="fas fa-inbox" style="font-size: 24px; margin-bottom: 10px; display: block;"></i>
                        <p>No sitio data available yet.</p>
                    </div>
                @endif
            </div>
        </div>
    </div>

    <!-- Recent Households -->
    <div class="col-lg-6 mb-4">
        <div class="card dashboard-panel" style="background: white; border-radius: 14px; box-shadow: 0 4px 20px rgba(0,0,0,0.08); border: none; overflow: hidden;">
            <div class="card-header dashboard-panel-header d-flex justify-content-between align-items-center" style="background: linear-gradient(135deg,#f0f6ff,#e8f2fb); border-bottom: 2px solid rgba(26,58,92,0.12); padding: 18px 20px;">
                <h6 style="margin: 0; font-weight: 700; color: #1a3a5c;">
                    <i class="fas fa-history me-2" style="color:#1db87e;"></i>Recent Households
                </h6>
                <a href="{{ route('admin.households.index') }}" class="btn btn-sm btn-outline-primary" style="font-size: 12px; font-weight: 600;">
                    <i class="fas fa-list me-1"></i> View All
                </a>
            </div>
            <div class="card-body" style="padding: 20px;">
                @if($recentHouseholds->count() > 0)
                    <div class="list-group">
                        @foreach($recentHouseholds as $household)
                            <a href="{{ route('admin.households.show', $household) }}"
                               class="list-group-item" style="display: flex; justify-content: space-between; align-items: center; padding: 13px 0; border: none; border-bottom: 1px solid rgba(0,0,0,0.05); text-decoration: none; color: inherit; transition: background 0.2s; border-radius: 0;">
                                <div>
                                    <h6 style="margin: 0 0 4px 0; font-weight: 700; color: #1a3a5c; font-size:13.5px;">
                                        {{ $household->household_id }} — {{ $household->household_name }}
                                    </h6>
                                    <small style="color: #9ca3af;">
                                        {{ $household->address?->purok_sitio ?? 'No location' }}
                                    </small>
                                </div>
                                <span class="badge" style="background: linear-gradient(135deg,#1db87e,#159962); color: white; padding: 7px 12px; border-radius: 20px; font-size:11px;">
                                    {{ $household->members->count() }} members
                                </span>
                            </a>
                        @endforeach
                    </div>
                @else
                    <div style="text-align: center; padding: 30px; color: #999;">
                        <i class="fas fa-inbox" style="font-size: 24px; margin-bottom: 10px; display: block;"></i>
                        <p>No households found.</p>
                    </div>
                @endif
            </div>
        </div>
    </div>
</div>

<!-- Available Sitios & Dynamic Puroks in Barangay Mambaling -->
<div class="row mb-4">
    <div class="col-12">
        <div class="card dashboard-panel" style="background: white; border-radius: 14px; box-shadow: 0 4px 20px rgba(0,0,0,0.08); border: none; overflow: hidden;">
            <div class="card-header dashboard-panel-header d-flex justify-content-between align-items-center" style="background: linear-gradient(135deg,#f0f6ff,#e8f2fb); border-bottom: 2px solid rgba(26,58,92,0.12); padding: 18px 20px;">
                <div class="d-flex align-items-center gap-2">
                    <h6 style="margin: 0; font-weight: 700; color: #1a3a5c;">
                        <i class="fas fa-map-location-dot me-2" style="color:#1db87e;"></i>Sitios & Puroks in Barangay Mambaling
                    </h6>
                    <a href="{{ route('admin.sitios.index') }}" class="badge text-decoration-none" style="background: #1a3a5c; color: white; font-size: 11px;" title="View all sitios and puroks">
                        {{ isset($mambalingSitios) ? $mambalingSitios->count() : 0 }} Sitios Available
                    </a>
                </div>
                @if(auth()->user()?->isCaptain() || auth()->user()?->isSuperAdmin())
                    <a href="{{ route('admin.sitios.index') }}" class="btn btn-sm btn-outline-primary" style="font-size: 12px; font-weight: 600;">
                        <i class="fas fa-sliders me-1"></i> Manage Sitios & Puroks
                    </a>
                @endif
            </div>
            <div class="card-body" style="padding: 20px;">
                @if(isset($mambalingSitios) && $mambalingSitios->count() > 0)
                    <div class="table-responsive">
                        <table class="table table-sm table-hover mb-0" style="background: transparent;">
                            <thead>
                                <tr style="border-bottom: 2px solid rgba(26,58,92,0.12); background: #f8fafc;">
                                    <th style="font-weight: 700; color: #1a3a5c; font-size:12px; padding: 10px 14px;">Sitio Name</th>
                                    <th style="font-weight: 700; color: #1a3a5c; text-align: right; font-size:12px; padding: 10px 14px;">Number of Puroks</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($mambalingSitios as $sitio)
                                    @php
                                        $sitioHouseholdsRoute = route('admin.households.index', ['active_sitio_id' => $sitio->sitio_id]);
                                        $sitioManageRoute = route('admin.sitios.index', ['search' => $sitio->sitio_name]);
                                    @endphp
                                    <tr class="clickable-row" onclick="window.location.href='{{ $sitioHouseholdsRoute }}'" style="border-bottom: 1px solid #f1f1f1;">
                                        <td style="padding: 12px 14px; font-weight: 600; color: #172b4d;">
                                            <a href="{{ $sitioHouseholdsRoute }}" class="cell-link" onclick="event.stopPropagation();" title="View households in {{ $sitio->sitio_name }}">
                                                <i class="fas fa-map-pin me-1 text-muted" style="font-size: 12px;"></i>
                                                {{ $sitio->sitio_name }}
                                            </a>
                                        </td>
                                        <td style="padding: 12px 14px; text-align: right;">
                                            <a href="{{ $sitioManageRoute }}" class="badge text-decoration-none" onclick="event.stopPropagation();" style="background: #e8f7f0; color: #159962; font-size: 12px; font-weight: 700; padding: 5px 12px; border-radius: 12px;" title="View puroks under {{ $sitio->sitio_name }}">
                                                {{ $sitio->puroks_count }} {{ Str::plural('Purok', $sitio->puroks_count) }}
                                            </a>
                                        </td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>
                @else
                    <div style="text-align: center; padding: 30px; color: #999;">
                        <i class="fas fa-inbox" style="font-size: 24px; margin-bottom: 10px; display: block;"></i>
                        <p>No sitio records found in Barangay Mambaling.</p>
                    </div>
                @endif
            </div>
        </div>
    </div>
</div>

<!-- Quick Actions -->
<div class="row">
    <div class="col-12">
        <div class="dashboard-actions">
            <h6>
                <i class="fas fa-bolt me-2" style="color:#159962;"></i>Quick Actions
            </h6>
            <div style="display: flex; gap: 10px; flex-wrap: wrap;">
                <a href="{{ route('admin.households.create') }}" class="btn btn-primary btn-sm">
                    <i class="fas fa-pen"></i> Add Household
                </a>
                <a href="{{ route('csv.upload') }}" class="btn btn-success btn-sm">
                    <i class="fas fa-file-csv"></i> Upload CSV
                </a>
                @if(auth()->user()?->canManageAccounts())
                    <a href="{{ route('admin.accounts.create') }}" class="btn btn-primary btn-sm">
                        <i class="fas fa-user-plus"></i> Add Account
                    </a>
                @endif
                <a href="{{ route('admin.households.index') }}" class="btn btn-info btn-sm">
                    <i class="fas fa-list"></i> Households
                </a>
                <a href="{{ route('admin.analytics.index') }}" class="btn btn-info btn-sm">
                    <i class="fas fa-chart-bar"></i> Analytics
                </a>
            </div>
        </div>
    </div>
</div>

</div>

<!-- Modal for Viewing Vulnerable Persons by Purok -->
<div class="modal fade" id="purokVulnerableModal" tabindex="-1" aria-labelledby="purokVulnerableModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content" style="border-radius: 14px; border: none; box-shadow: 0 10px 30px rgba(0,0,0,0.15); overflow: hidden;">
            <div class="modal-header" style="background: linear-gradient(135deg,#1a3a5c,#102a45); color: white; padding: 16px 22px;">
                <div>
                    <h5 class="modal-title fw-bold" id="purokVulnerableModalLabel" style="font-size: 16px;">
                        <i class="fas fa-users-viewfinder text-danger me-2"></i>
                        <span id="modalPurokTitle">Vulnerable Residents in Purok</span>
                    </h5>
                    <small id="modalSitioSubtitle" style="color: #cbd5e1; font-size: 12px;"></small>
                </div>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body" style="padding: 20px;">
                <div id="modalBadgesContainer" class="d-flex flex-wrap gap-2 mb-3"></div>
                <div class="table-responsive">
                    <table class="table table-sm table-hover align-middle mb-0" style="font-size: 12.5px;">
                        <thead style="background: #f1f5f9; color: #475569; font-size: 11.5px; text-transform: uppercase;">
                            <tr>
                                <th style="padding: 10px 14px;">Resident Name</th>
                                <th style="padding: 10px 14px;">Household</th>
                                <th style="padding: 10px 14px;">Age / Sex</th>
                                <th style="padding: 10px 14px;">Vulnerability Category</th>
                                <th style="padding: 10px 14px; text-align: right;">Action</th>
                            </tr>
                        </thead>
                        <tbody id="modalResidentsTableBody">
                            <!-- Populated dynamically via JS -->
                        </tbody>
                    </table>
                </div>
            </div>
            <div class="modal-footer d-flex justify-content-between align-items-center" style="background: #f8fafc; padding: 12px 20px; border-top: 1px solid #e2e8f0;">
                <a id="modalViewAllResidentsBtn" href="#" class="btn btn-sm btn-primary" style="background: #1a3a5c; border-color: #1a3a5c;">
                    <i class="fas fa-arrow-up-right-from-square me-1"></i> Open in Residents Management
                </a>
                <button type="button" class="btn btn-sm btn-secondary" data-bs-dismiss="modal">Close</button>
            </div>
        </div>
    </div>
</div>

@push('scripts')
<script>
    // Function to populate and open modal
    function openPurokModal(purokData) {
        if (!purokData) return;

        document.getElementById('modalPurokTitle').textContent = 'Vulnerable Residents in ' + (purokData.purok_name || 'Selected Purok');
        document.getElementById('modalSitioSubtitle').textContent = 'Sitio: ' + (purokData.sitio_name || 'N/A') + ' · Total: ' + (purokData.vulnerable_count || 0) + ' vulnerable individual(s)';

        // Badges container
        const badgesCont = document.getElementById('modalBadgesContainer');
        badgesCont.innerHTML = `
            <span class="badge bg-danger fs-6 px-3 py-2"><i class="fas fa-shield-heart me-1"></i> ${purokData.vulnerable_count || 0} Total Vulnerable</span>
            ${purokData.seniors_count > 0 ? `<span class="badge" style="background: #dcfce7; color: #15803d; border: 1px solid #bbf7d0;"><i class="fas fa-person-cane me-1"></i> ${purokData.seniors_count} Senior(s)</span>` : ''}
            ${purokData.pwd_count > 0 ? `<span class="badge" style="background: #fee2e2; color: #b91c1c; border: 1px solid #fecaca;"><i class="fas fa-wheelchair me-1"></i> ${purokData.pwd_count} PWD</span>` : ''}
            ${purokData.pregnant_count > 0 ? `<span class="badge" style="background: #e0f2fe; color: #0369a1; border: 1px solid #bae6fd;"><i class="fas fa-person-pregnant me-1"></i> ${purokData.pregnant_count} Pregnant</span>` : ''}
            ${purokData.children_count > 0 ? `<span class="badge" style="background: #fef3c7; color: #b45309; border: 1px solid #fde68a;"><i class="fas fa-child me-1"></i> ${purokData.children_count} Child(ren)</span>` : ''}
        `;

        // Table body
        const tbody = document.getElementById('modalResidentsTableBody');
        tbody.innerHTML = '';
        (purokData.residents || []).forEach(r => {
            const tr = document.createElement('tr');
            tr.style.borderBottom = '1px solid #f1f5f9';

            let tagBadges = '';
            (r.tags || []).forEach(t => {
                tagBadges += `<span class="badge bg-${t.class} me-1 mb-1" style="font-size: 10.5px;"><i class="${t.icon} me-1"></i>${t.label}</span>`;
            });

            const initial = (r.full_name || 'R').charAt(0).toUpperCase();
            const ageDisplay = r.age !== null && r.age !== undefined ? `${r.age} yrs old` : 'N/A';
            const genderDisplay = r.gender || (r.sex === 'F' ? 'Female' : 'Male') || 'N/A';
            const purokBadge = r.purok_name ? `<span class="badge text-secondary border ms-1" style="font-size: 10px; background: #f8fafc;"><i class="fas fa-location-dot me-1 text-danger"></i>${r.purok_name}</span>` : '';

            tr.innerHTML = `
                <td style="padding: 10px 14px;">
                    <div class="d-flex align-items-center gap-2">
                        <div style="width: 28px; height: 28px; border-radius: 50%; background: #e0f2fe; color: #0369a1; display: inline-flex; align-items: center; justify-content: center; font-weight: 700; font-size: 11px;">
                            ${initial}
                        </div>
                        <a href="/admin/residents?household_id=${encodeURIComponent(r.household_id)}" class="fw-bold text-decoration-none" style="color: #1a3a5c;" title="View in resident records">
                            ${r.full_name}
                        </a>
                    </div>
                </td>
                <td style="padding: 10px 14px;">
                    <a href="/admin/households/${encodeURIComponent(r.household_id)}" class="text-decoration-none fw-semibold" style="color: #2563eb;" title="View household details">
                        <i class="fas fa-home me-1 text-muted"></i>${r.household_name}
                    </a>
                    ${purokBadge}
                    <small class="text-muted d-block" style="font-size: 10.5px;">${r.household_id}</small>
                </td>
                <td style="padding: 10px 14px; color: #334155;">
                    <span class="fw-semibold">${ageDisplay}</span>
                    <span class="text-muted">· ${genderDisplay}</span>
                </td>
                <td style="padding: 10px 14px;">
                    <div class="d-flex flex-wrap gap-1">${tagBadges}</div>
                </td>
                <td style="padding: 10px 14px; text-align: right;">
                    <div class="btn-group btn-group-sm">
                        <a href="/admin/households/${encodeURIComponent(r.household_id)}" class="btn btn-outline-secondary btn-sm py-1 px-2" style="font-size: 11px;" title="View household">
                            <i class="fas fa-home me-1"></i> Household
                        </a>
                        <a href="/admin/residents?household_id=${encodeURIComponent(r.household_id)}" class="btn btn-outline-primary btn-sm py-1 px-2" style="font-size: 11px;" title="View resident">
                            <i class="fas fa-user me-1"></i> Resident
                        </a>
                    </div>
                </td>
            `;
            tbody.appendChild(tr);
        });

        // Link to residents page
        const viewAllBtn = document.getElementById('modalViewAllResidentsBtn');
        if (purokData.purok_id) {
            viewAllBtn.href = `/admin/residents?purok_id=${purokData.purok_id}&category=vulnerable`;
        } else if (purokData.sitio_id) {
            viewAllBtn.href = `/admin/residents?sitio_id=${purokData.sitio_id}&category=vulnerable`;
        } else {
            viewAllBtn.href = '/admin/residents?category=vulnerable';
        }

        const modalEl = document.getElementById('purokVulnerableModal');
        const modal = bootstrap.Modal.getOrCreateInstance(modalEl);
        modal.show();
    }
</script>
@endpush
@endsection
