@extends('layouts.admin')

@push('styles')
    <style>
        .container-fluid .btn-info {
            background-color: #343940;
            border-color: #343940;
            color: #fff;
        }

        .container-fluid .btn-info:hover {
            background-color: #202328;
            border-color: #202328;
            color: #fff;
        }

        .container-fluid .badge.bg-info {
            background-color: #eceef0 !important;
            color: #252a30 !important;
        }

        .container-fluid .residents-pagination .page-link {
            color: #252a30;
            border-color: #d6d9dd;
        }

        .container-fluid .residents-pagination .page-link:hover {
            background-color: #e3e5e8;
            border-color: #bec3c9;
            color: #252a30;
        }

        .container-fluid .residents-pagination .page-item.active .page-link {
            background-color: #343940;
            border-color: #343940;
            color: #fff;
        }
    </style>
@endpush

@section('page_title', 'Residents')
@section('page_icon')
    <i class="fas fa-users"></i>
@endsection

@section('content')
<div class="container-fluid">

    {{-- Flash Messages --}}
    @if(session('success'))
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="fas fa-check-circle me-2"></i>{{ session('success') }}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    @endif
    @if(session('error'))
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="fas fa-exclamation-circle me-2"></i>{{ session('error') }}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    @endif

    {{-- Page Header --}}
    <div class="row mb-3">
        <div class="col-12 d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div>
                <h5 style="margin:0; font-weight:700; color:#172b4d;">
                    @if($selectedHouseholdId)
                        Residents of
                        <span style="color:#1a3a5c;">
                            {{ $households->firstWhere('household_id', $selectedHouseholdId)?->household_name ?? 'Selected Household' }}
                        </span>
                        <span class="badge" style="background:#1a3a5c; color:white; font-size:.8rem;">
                            {{ $residents->total() }} resident(s)
                        </span>
                    @else
                        Residents in {{ $selectedBarangay ? $selectedBarangay->barangay_name : 'Barangay Mambaling' }}
                        <span class="badge" style="background:#1a3a5c; color:white; font-size:.8rem;">
                            {{ $groupedResidents ? $groupedResidents->flatten()->count() : 0 }} total
                        </span>
                    @endif
                    @if(!empty($selectedCategory) && isset($categoryLabels[$selectedCategory]))
                        <span class="badge bg-warning text-dark ms-1" style="font-size:.78rem;">
                            <i class="fas fa-filter me-1"></i>{{ $categoryLabels[$selectedCategory] }}
                        </span>
                    @endif
                    @if(!empty($selectedSitio))
                        <span class="badge bg-info text-dark ms-1" style="font-size:.78rem;">
                            <i class="fas fa-map-pin me-1"></i>{{ $selectedSitio->sitio_name }}
                        </span>
                    @endif
                    @if(!empty($selectedPurok))
                        <span class="badge bg-secondary text-white ms-1" style="font-size:.78rem;">
                            <i class="fas fa-location-arrow me-1"></i>{{ $selectedPurok->purok_name ?? $selectedPurok->name }}
                            @if($selectedPurok->sitio)
                                ({{ $selectedPurok->sitio->sitio_name ?? $selectedPurok->sitio->name }})
                            @endif
                        </span>
                    @endif
                </h5>
                <small class="text-muted">
                    Barangay scope: <strong>{{ $selectedBarangay ? $selectedBarangay->barangay_name : 'Mambaling' }}</strong>
                    ({{ $selectedBarangay?->city?->city_name ?? 'Cebu City' }})
                </small>
            </div>
            <div class="d-flex gap-2">
                @if(!empty($selectedCategory) || !empty($selectedSitio) || !empty($selectedPurok) || !empty($selectedHouseholdId))
                    <a href="{{ route('admin.residents.index') }}" class="btn btn-outline-secondary btn-sm">
                        <i class="fas fa-times me-1"></i> Clear Filters
                    </a>
                @endif
                <a href="{{ route('admin.households.index') }}" class="btn btn-primary btn-sm">
                    <i class="fas fa-home"></i> Household Management
                </a>
            </div>
        </div>
    </div>

    {{-- Filters (Fixed Mambaling scope + Household + Category) --}}
    <div class="card mb-4" style="background:white; border-radius:10px; border:1px solid #dfe1e6; box-shadow:0 1px 3px rgba(9,30,66,.06);">
        <div class="card-body" style="padding:16px 20px;">
            <form method="GET" action="{{ route('admin.residents.index') }}" class="row g-2 align-items-end">
                @if(!empty($selectedSitioId))
                    <input type="hidden" name="sitio_id" value="{{ $selectedSitioId }}">
                @endif
                @if(!empty($selectedPurokId))
                    <input type="hidden" name="purok_id" value="{{ $selectedPurokId }}">
                @endif
                <div class="col-md-5">
                    <label class="form-label fw-semibold" style="font-size:.82rem; color:#5e6c84;">
                        <i class="fas fa-filter me-1"></i> Filter by Household
                    </label>
                    <select name="household_id" id="household_filter" class="form-select form-select-sm">
                        <option value="">— Show all households (grouped) —</option>
                        @foreach($households as $hh)
                            <option value="{{ $hh->household_id }}"
                                {{ $selectedHouseholdId == $hh->household_id ? 'selected' : '' }}>
                                {{ $hh->household_name }} ({{ $hh->household_id }})
                            </option>
                        @endforeach
                    </select>
                </div>

                <div class="col-md-4">
                    <label class="form-label fw-semibold" style="font-size:.82rem; color:#5e6c84;">
                        <i class="fas fa-users-viewfinder me-1"></i> Filter by Category
                    </label>
                    <select name="category" id="category_filter" class="form-select form-select-sm">
                        <option value="">— All Resident Categories —</option>
                        @foreach(($categoryLabels ?? []) as $catKey => $catLabel)
                            <option value="{{ $catKey }}" {{ ($selectedCategory ?? '') === $catKey ? 'selected' : '' }}>
                                {{ $catLabel }}
                            </option>
                        @endforeach
                    </select>
                </div>

                <div class="col-md-3 d-flex gap-2">
                    <button type="submit" class="btn btn-primary btn-sm flex-grow-1" style="background-color:#1a3a5c; border-color:#1a3a5c;">
                        <i class="fas fa-search me-1"></i> Filter
                    </button>
                    <a href="{{ route('admin.residents.index') }}" class="btn btn-secondary btn-sm">
                        <i class="fas fa-redo me-1"></i> Reset
                    </a>
                </div>
            </form>
        </div>
    </div>

    {{-- ========================================================
         GROUPED VIEW — default, no household filter selected
    ========================================================= --}}
    @if($groupedResidents !== null)

        @forelse($groupedResidents as $householdId => $members)
            @php $hh = $members->first()->household; @endphp

            {{-- Household Group Header --}}
            <div class="mt-4" style="
                background: linear-gradient(135deg, #172b4d 0%, #253858 100%);
                border-radius: 8px 8px 0 0;
                padding: 12px 20px;
                display: flex;
                align-items: center;
                justify-content: space-between;
            ">
                <div>
                    <div style="font-size:.68rem; font-weight:700; color:rgba(255,255,255,.7); letter-spacing:.1em; text-transform:uppercase; margin-bottom:2px;">
                        HOUSEHOLD
                    </div>
                    <div style="font-size:1.05rem; font-weight:700; color:white;">
                        @if($hh)
                            <a href="{{ route('admin.households.show', $hh) }}" style="color:white; text-decoration:none;" title="View Household Details">
                                {{ $hh->household_name ?? 'Unknown Household' }} <i class="fas fa-external-link-alt ms-1" style="font-size:.75rem; opacity:.75;"></i>
                            </a>
                        @else
                            Unknown Household
                        @endif
                        <small style="color:rgba(255,255,255,.7); font-size:.8rem; font-weight:normal; margin-left:8px;">
                            ID: {{ $hh?->household_id ?? $householdId }}
                        </small>
                    </div>
                    @if($hh?->address?->purok_sitio)
                        <div style="font-size:.78rem; color:rgba(255,255,255,.8); margin-top:2px;">
                            <i class="fas fa-map-marker-alt me-1"></i>{{ $hh->address->purok_sitio }}
                        </div>
                    @endif
                </div>

                <div class="d-flex align-items-center gap-2">
                    <span class="badge" style="background:rgba(255,255,255,.2); color:white; font-size:.8rem; font-weight:600; padding:6px 12px;">
                        {{ $members->count() }} {{ $members->count() === 1 ? 'resident' : 'residents' }}
                    </span>
                    @if($hh)
                        <a href="{{ route('admin.residents.create', $hh) }}" class="btn btn-sm btn-light" style="font-size:.78rem; font-weight:600;">
                            <i class="fas fa-user-plus me-1"></i> Add Member
                        </a>
                    @endif
                </div>
            </div>

            {{-- Members table for this household --}}
            <div class="card mb-0" style="border-radius:0 0 8px 8px; border:1px solid #dfe1e6; border-top:none; overflow:hidden; margin-bottom:16px!important;">
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead style="background:#f4f5f7;">
                            <tr style="border-bottom:1px solid #dfe1e6;">
                                <th style="padding:10px 15px; font-weight:600; color:#5e6c84; font-size:.82rem; white-space:nowrap;">Name</th>
                                <th style="padding:10px 15px; font-weight:600; color:#5e6c84; font-size:.82rem; white-space:nowrap;">Household Relationship</th>
                                <th style="padding:10px 15px; font-weight:600; color:#5e6c84; font-size:.82rem; white-space:nowrap;">Age</th>
                                <th style="padding:10px 15px; font-weight:600; color:#5e6c84; font-size:.82rem; white-space:nowrap;">Sex</th>
                                <th style="padding:10px 15px; font-weight:600; color:#5e6c84; font-size:.82rem; white-space:nowrap;">Occupation</th>
                                <th style="padding:10px 15px; font-weight:600; color:#5e6c84; font-size:.82rem; white-space:nowrap;">Educational Attainment</th>
                                <th style="padding:10px 15px; font-weight:600; color:#5e6c84; font-size:.82rem; white-space:nowrap;">Vulnerability</th>
                                <th style="padding:10px 15px; font-weight:600; color:#5e6c84; font-size:.82rem; text-align:right; white-space:nowrap;">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach($members as $resident)
                            <tr style="border-bottom:1px solid #f1f1f1;">
                                <td style="padding:10px 15px; vertical-align:middle; white-space:nowrap;">
                                    <strong style="color:#172b4d;">{{ $resident->full_name }}</strong>
                                </td>
                                <td style="padding:10px 15px; vertical-align:middle; white-space:nowrap;">
                                    @if(strtolower((string)$resident->relation) === 'head')
                                        <span class="badge" style="background:#1a3a5c; color:white; font-weight:700;">Head</span>
                                    @else
                                        <span class="badge bg-light text-dark border">{{ $resident->relation ?: 'Member' }}</span>
                                    @endif
                                </td>
                                <td style="padding:10px 15px; vertical-align:middle; white-space:nowrap;">
                                    {{ $resident->age ?? 'N/A' }}
                                </td>
                                <td style="padding:10px 15px; vertical-align:middle; white-space:nowrap;">
                                    {{ $resident->gender ? ucfirst($resident->gender) : ($resident->sex ?? 'N/A') }}
                                </td>
                                <td style="padding:10px 15px; vertical-align:middle; white-space:nowrap;">
                                    {{ $resident->occupation ?: 'N/A' }}
                                </td>
                                <td style="padding:10px 15px; vertical-align:middle; white-space:nowrap;">
                                    {{ $resident->education_level ?: 'N/A' }}
                                </td>
                                <td style="padding:10px 15px; vertical-align:middle; white-space:nowrap;">
                                    <div class="d-flex flex-wrap gap-1">
                                        @if($resident->is_pwd)
                                            <span class="badge bg-warning text-dark">PWD</span>
                                        @endif
                                        @if($resident->is_senior)
                                            <span class="badge bg-info text-dark">Senior</span>
                                        @endif
                                        @if($resident->is_pregnant)
                                            <span class="badge text-white" style="background-color:#e83e8c;">Pregnant</span>
                                        @endif
                                        @if(!$resident->is_pwd && !$resident->is_senior && !$resident->is_pregnant)
                                            <span class="text-muted" style="font-size:.82rem;">None</span>
                                        @endif
                                    </div>
                                </td>
                                <td style="padding:10px 15px; vertical-align:middle; text-align:right; white-space:nowrap;">
                                    <a href="{{ route('admin.residents.edit', $resident) }}" class="btn btn-sm btn-outline-secondary" title="Edit">
                                        <i class="fas fa-edit"></i>
                                    </a>
                                    @if(auth()->user()?->canDeleteHouseholds())
                                    <form action="{{ route('admin.residents.destroy', $resident) }}" method="POST" class="d-inline">
                                        @csrf
                                        @method('DELETE')
                                        <button type="submit" class="btn btn-sm btn-outline-danger"
                                                onclick="return confirm('Remove {{ addslashes($resident->full_name) }}?\nThis will NOT remove other household members.')" title="Remove Resident">
                                            <i class="fas fa-trash"></i>
                                        </button>
                                    </form>
                                    @endif
                                </td>
                            </tr>
                            @endforeach
                        </tbody>
                    </table>
                </div>
            </div>

        @empty
            <div class="card" style="border:1px solid #dfe1e6;">
                <div class="card-body text-center py-5">
                    <i class="fas fa-users fa-3x mb-3 d-block" style="color:#b3bac5;"></i>
                    <p class="text-muted mb-0">No residents found in {{ $selectedBarangay ? $selectedBarangay->barangay_name : 'this barangay' }}.</p>
                </div>
            </div>
        @endforelse

    {{-- ========================================================
         FILTERED VIEW — a specific household is selected
    ========================================================= --}}
    @else

        <div class="card" style="background:white; border-radius:8px; border:1px solid #dfe1e6; box-shadow:0 1px 3px rgba(9,30,66,.06);">
            <div class="card-body table-responsive p-0">
                <table class="table table-hover mb-0">
                    <thead style="background:#f4f5f7;">
                        <tr style="border-bottom:1px solid #dfe1e6;">
                            <th style="padding:12px 15px; font-weight:600; color:#5e6c84; font-size:.82rem; white-space:nowrap;">Name</th>
                            <th style="padding:12px 15px; font-weight:600; color:#5e6c84; font-size:.82rem; white-space:nowrap;">Household</th>
                            <th style="padding:12px 15px; font-weight:600; color:#5e6c84; font-size:.82rem; white-space:nowrap;">Household Relationship</th>
                            <th style="padding:12px 15px; font-weight:600; color:#5e6c84; font-size:.82rem; white-space:nowrap;">Age</th>
                            <th style="padding:12px 15px; font-weight:600; color:#5e6c84; font-size:.82rem; white-space:nowrap;">Sex</th>
                            <th style="padding:12px 15px; font-weight:600; color:#5e6c84; font-size:.82rem; white-space:nowrap;">Occupation</th>
                            <th style="padding:12px 15px; font-weight:600; color:#5e6c84; font-size:.82rem; white-space:nowrap;">Educational Attainment</th>
                            <th style="padding:12px 15px; font-weight:600; color:#5e6c84; font-size:.82rem; white-space:nowrap;">Vulnerability</th>
                            <th style="padding:12px 15px; font-weight:600; color:#5e6c84; font-size:.82rem; text-align:right; white-space:nowrap;">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        @forelse($residents as $resident)
                        <tr style="border-bottom:1px solid #f1f1f1;">
                            <td style="padding:12px 15px; vertical-align:middle; white-space:nowrap;">
                                <strong>{{ $resident->full_name }}</strong>
                            </td>
                            <td style="padding:12px 15px; vertical-align:middle; white-space:nowrap;">
                                <span class="badge" style="background:#172b4d; color:white;">
                                    {{ $resident->household?->household_name ?? 'N/A' }}
                                </span>
                            </td>
                            <td style="padding:12px 15px; vertical-align:middle; white-space:nowrap;">
                                @if(strtolower((string)$resident->relation) === 'head')
                                    <span class="badge" style="background:#1a3a5c; color:white; font-weight:700;">Head</span>
                                @else
                                    <span class="badge bg-light text-dark border">{{ $resident->relation ?: 'Member' }}</span>
                                @endif
                            </td>
                            <td style="padding:12px 15px; vertical-align:middle; white-space:nowrap;">
                                {{ $resident->age ?? 'N/A' }}
                            </td>
                            <td style="padding:12px 15px; vertical-align:middle; white-space:nowrap;">
                                {{ $resident->gender ? ucfirst($resident->gender) : ($resident->sex ?? 'N/A') }}
                            </td>
                            <td style="padding:12px 15px; vertical-align:middle; white-space:nowrap;">
                                {{ $resident->occupation ?: 'N/A' }}
                            </td>
                            <td style="padding:12px 15px; vertical-align:middle; white-space:nowrap;">
                                {{ $resident->education_level ?: 'N/A' }}
                            </td>
                            <td style="padding:12px 15px; vertical-align:middle; white-space:nowrap;">
                                <div class="d-flex flex-wrap gap-1">
                                    @if($resident->is_pwd)
                                        <span class="badge bg-warning text-dark">PWD</span>
                                    @endif
                                    @if($resident->is_senior)
                                        <span class="badge bg-info text-dark">Senior</span>
                                    @endif
                                    @if($resident->is_pregnant)
                                        <span class="badge text-white" style="background-color:#e83e8c;">Pregnant</span>
                                    @endif
                                    @if(!$resident->is_pwd && !$resident->is_senior && !$resident->is_pregnant)
                                        <span class="text-muted" style="font-size:.82rem;">None</span>
                                    @endif
                                </div>
                            </td>
                            <td style="padding:12px 15px; vertical-align:middle; text-align:right; white-space:nowrap;">
                                <a href="{{ route('admin.residents.edit', $resident) }}" class="btn btn-sm btn-outline-secondary" title="Edit">
                                    <i class="fas fa-edit"></i>
                                </a>
                                @if(auth()->user()?->canDeleteHouseholds())
                                <form action="{{ route('admin.residents.destroy', $resident) }}" method="POST" class="d-inline">
                                    @csrf
                                    @method('DELETE')
                                    <button type="submit" class="btn btn-sm btn-outline-danger"
                                            onclick="return confirm('Delete {{ addslashes($resident->full_name) }}?\nThis will NOT remove other household members.')">
                                        <i class="fas fa-trash"></i>
                                    </button>
                                </form>
                                @endif
                            </td>
                        </tr>
                        @empty
                        <tr>
                            <td colspan="12" class="text-center py-4 text-muted">
                                No residents found in this household.
                            </td>
                        </tr>
                        @endforelse
                    </tbody>
                </table>
            </div>
            @if($residents->hasPages())
                <div class="card-footer d-flex justify-content-between align-items-center bg-white border-top residents-pagination py-2">
                    <div class="text-muted" style="font-size: .85rem;">
                        Showing {{ $residents->firstItem() }} to {{ $residents->lastItem() }} of {{ $residents->total() }} residents
                    </div>
                    <div>
                        {{ $residents->links('pagination::bootstrap-5') }}
                    </div>
                </div>
            @endif
        </div>

    @endif

</div>
@endsection
