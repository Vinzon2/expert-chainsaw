@extends('layouts.admin')

@section('page_title', 'Household Details')
@section('page_icon')
    <i class="fas fa-home"></i>
@endsection

@push('styles')
<style>
    .st-hh-details .card {
        border: 1px solid #e2eaf1 !important;
        border-radius: 14px !important;
        box-shadow: 0 4px 16px rgba(15,35,56,.055) !important;
        background: #ffffff;
    }
    .st-hh-details .card-header {
        background: #f8fafc !important;
        border-bottom: 1px solid #e3eaf1 !important;
        padding: 18px 22px !important;
    }
    .st-hh-details .card-header h6 {
        margin: 0;
        font-weight: 700;
        color: #1a3a5c;
        font-size: 15px;
        display: flex;
        align-items: center;
        gap: 8px;
    }
    .st-hh-details .card-body {
        padding: 22px !important;
    }
    .st-hh-details .info-label {
        color: #6b7c8d;
        font-size: 11px;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: .5px;
        margin-bottom: 4px;
        display: block;
    }
    .st-hh-details .info-value {
        color: #1a2d42;
        font-size: 14px;
        font-weight: 600;
        margin-bottom: 0;
    }
    .st-hh-details .head-callout {
        background: linear-gradient(135deg, #f0f7ff 0%, #e8f3fc 100%);
        border: 1px solid #c7e0f6;
        border-radius: 12px;
        padding: 18px 22px;
    }
    .st-hh-details .member-table th {
        background: #f4f7fa !important;
        color: #536477 !important;
        border-bottom: 1px solid #e3eaf1 !important;
        font-size: 11px;
        letter-spacing: .45px;
        text-transform: uppercase;
        padding: 14px 16px !important;
    }
    .st-hh-details .member-table td {
        padding: 14px 16px !important;
        border-bottom: 1px solid #edf1f5;
        vertical-align: middle;
        color: #293b4d;
    }
    .st-hh-details .member-table tbody tr:hover {
        background: #fbfcfe;
    }
    .st-hh-details .member-avatar {
        width: 38px;
        height: 38px;
        border-radius: 50%;
        background: #e2eaf1;
        color: #1a3a5c;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-weight: 700;
        font-size: 13px;
    }
    .st-hh-details .member-avatar.is-head {
        background: #1a3a5c;
        color: #ffffff;
    }
</style>
@endpush

@section('content')
<div class="st-hh-details">
    @php
        $head = $household->members->first(function ($m) {
            return !empty($m->is_household_head) || strtolower($m->relation ?? '') === 'head';
        });
        $sitioName = $household->address?->sitio?->sitio_name 
            ?? $household->address?->purok_sitio 
            ?? 'No Sitio Assigned';
        $purokName = $household->address?->purok?->purok_name 
            ?? 'No Purok Assigned';
    @endphp

    <!-- Header Section with Metadata & Actions -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="d-flex justify-content-between align-items-start flex-wrap gap-3">
                <div>
                    <div class="d-flex align-items-center gap-2 flex-wrap mb-2">
                        <h3 class="mb-0 fw-bold" style="color: #1a3a5c; font-size: 24px;">
                            {{ $household->household_name ?: 'Household ' . $household->household_id }}
                        </h3>
                        <span class="badge bg-light text-primary border font-monospace px-2 py-1" style="font-size: 13px;">
                            {{ $household->household_id }}
                        </span>
                        @if($household->trashed())
                            <span class="badge bg-secondary px-2 py-1">
                                <i class="fas fa-archive me-1"></i> Archived
                            </span>
                        @else
                            <span class="badge bg-success px-2 py-1">
                                <i class="fas fa-check-circle me-1"></i> Active
                            </span>
                        @endif
                        <span class="badge px-2 py-1" style="background-color: #1a3a5c; color: white;">
                            <i class="fas fa-users me-1"></i> {{ $household->members->count() }} {{ \Illuminate\Support\Str::plural('Member', $household->members->count()) }}
                        </span>
                    </div>
                    <p class="text-muted mb-0" style="font-size: 13px;">
                        <i class="fas fa-map-marker-alt text-danger me-1"></i>
                        <span>{{ $sitioName }}</span>
                        @if($purokName !== 'No Purok Assigned')
                            <span class="mx-1">•</span>
                            <span>{{ $purokName }}</span>
                        @endif
                        <span class="mx-1">•</span>
                        <span>Barangay Mambaling, Cebu City</span>
                    </p>
                </div>

                <!-- Action Buttons -->
                <div class="d-flex gap-2 flex-wrap align-items-center">
                    @if($household->trashed())
                        @if(auth()->user()?->canDeleteHouseholds())
                            <form action="{{ route('admin.households.restore', $household->household_id) }}" method="POST" class="d-inline">
                                @csrf
                                <button type="submit" class="btn btn-success" onclick="return confirm('Restore this household and its members?')">
                                    <i class="fas fa-trash-restore me-1"></i> Restore
                                </button>
                            </form>
                        @endif
                        @if(auth()->user()?->canDeleteHouseholds())
                            <form action="{{ route('admin.households.force-delete', $household->household_id) }}" method="POST" class="d-inline">
                                @csrf
                                @method('DELETE')
                                <button type="submit" class="btn btn-danger" onclick="return confirm('PERMANENT ACTION: Are you sure you want to permanently delete this household and all its records? This cannot be undone.')">
                                    <i class="fas fa-trash-alt me-1"></i> Delete Permanently
                                </button>
                            </form>
                        @endif
                        <a href="{{ route('admin.households.index', ['status' => 'archived']) }}" class="btn btn-secondary">
                            <i class="fas fa-arrow-left me-1"></i> Back to Archived
                        </a>
                    @else
                        <a href="{{ route('admin.residents.create', $household) }}" class="btn btn-primary">
                            <i class="fas fa-user-plus me-1"></i> Add Resident
                        </a>
                        <a href="{{ route('admin.households.edit', $household) }}" class="btn btn-warning">
                            <i class="fas fa-edit me-1"></i> Edit Household
                        </a>
                        @if(auth()->user()?->canDeleteHouseholds())
                            <form action="{{ route('admin.households.destroy', $household) }}" method="POST" class="d-inline">
                                @csrf
                                @method('DELETE')
                                <button type="submit" class="btn btn-outline-danger" onclick="return confirm('Archive this household? It will be moved to archived records.')">
                                    <i class="fas fa-archive me-1"></i> Archive
                                </button>
                            </form>
                        @endif
                        <a href="{{ route('admin.households.index') }}" class="btn btn-secondary">
                            <i class="fas fa-arrow-left me-1"></i> Back
                        </a>
                    @endif
                </div>
            </div>

            @if($household->trashed())
                <div class="alert alert-warning mt-3 mb-0" style="border-radius: 10px;">
                    <i class="fas fa-archive me-1"></i> <strong>Archived Record:</strong> This household is currently archived and excluded from active barangay counts.
                </div>
            @endif
        </div>
    </div>

    <!-- Household Head Callout -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="card head-callout">
                <div class="d-flex align-items-center justify-content-between flex-wrap gap-3">
                    <div class="d-flex align-items-center gap-3">
                        <div class="member-avatar is-head" style="width: 48px; height: 48px; font-size: 18px;">
                            <i class="fas fa-crown text-warning"></i>
                        </div>
                        <div>
                            <div class="d-flex align-items-center gap-2 flex-wrap">
                                <span class="badge bg-primary px-2 py-1" style="font-size: 11px;">
                                    <i class="fas fa-crown me-1 text-warning"></i> Designated Household Head
                                </span>
                                @if($head)
                                    <span class="text-muted font-monospace" style="font-size: 12px;">{{ $head->member_id }}</span>
                                @endif
                            </div>
                            <h5 class="mb-0 fw-bold mt-1" style="color: #1a3a5c;">
                                {{ $head ? $head->name : 'No Household Head Designated' }}
                            </h5>
                        </div>
                    </div>

                    @if($head)
                        <div class="d-flex gap-4 flex-wrap">
                            <div>
                                <span class="info-label">Sex</span>
                                <span class="info-value">
                                    @if(strtoupper($head->sex ?? '') === 'M' || strtolower($head->gender ?? '') === 'male')
                                        <i class="fas fa-mars text-primary me-1"></i> Male
                                    @elseif(strtoupper($head->sex ?? '') === 'F' || strtolower($head->gender ?? '') === 'female')
                                        <i class="fas fa-venus text-danger me-1"></i> Female
                                    @else
                                        {{ $head->gender ?? 'N/A' }}
                                    @endif
                                </span>
                            </div>
                            <div>
                                <span class="info-label">Age</span>
                                <span class="info-value">{{ $head->age !== null ? $head->age . ' yrs old' : 'N/A' }}</span>
                            </div>
                            <div>
                                <span class="info-label">Date of Birth</span>
                                <span class="info-value">{{ $head->birth_date?->format('M d, Y') ?? 'N/A' }}</span>
                            </div>
                            <div>
                                <span class="info-label">Civil Status</span>
                                <span class="info-value">{{ $head->civil_status ?: 'N/A' }}</span>
                            </div>
                            <div>
                                <span class="info-label">Contact</span>
                                <span class="info-value">{{ $head->contact_number ?: ($household->contact_number ?: 'None') }}</span>
                            </div>
                        </div>
                    @else
                        <div>
                            <span class="text-muted" style="font-size: 13px;">
                                <i class="fas fa-info-circle me-1"></i> To designate a household head, edit a resident and set their relationship to "Head".
                            </span>
                        </div>
                    @endif
                </div>
            </div>
        </div>
    </div>

    <!-- Section A: Household Information & Address Grid -->
    <div class="row g-4 mb-4">
        <!-- Household Information Card -->
        <div class="col-lg-6">
            <div class="card h-100">
                <div class="card-header">
                    <h6><i class="fas fa-id-card text-primary"></i> Household Information</h6>
                </div>
                <div class="card-body">
                    <div class="row g-3">
                        <div class="col-sm-6">
                            <span class="info-label">Household Name</span>
                            <p class="info-value">{{ $household->household_name ?: 'N/A' }}</p>
                        </div>
                        <div class="col-sm-6">
                            <span class="info-label">Household Code / ID</span>
                            <p class="info-value font-monospace text-primary">{{ $household->household_id }}</p>
                        </div>
                        <div class="col-sm-6">
                            <span class="info-label">Household Number</span>
                            <p class="info-value">{{ $household->household_number ?: 'Not assigned' }}</p>
                        </div>
                        <div class="col-sm-6">
                            <span class="info-label">Total Registered Members</span>
                            <p class="info-value">
                                <span class="badge" style="background-color: #1a3a5c; color: white;">
                                    {{ $household->members->count() }} Members
                                </span>
                            </p>
                        </div>
                        <div class="col-sm-6">
                            <span class="info-label">Primary Contact Number</span>
                            <p class="info-value">
                                <i class="fas fa-phone-alt text-muted me-1"></i>
                                {{ $household->contact_number ?: 'Not provided' }}
                            </p>
                        </div>
                        <div class="col-sm-6">
                            <span class="info-label">Emergency Contact</span>
                            <p class="info-value">
                                <i class="fas fa-phone-volume text-danger me-1"></i>
                                {{ $household->emergency_contact ?: 'Not provided' }}
                            </p>
                        </div>
                        <div class="col-sm-6">
                            <span class="info-label">Email Address</span>
                            <p class="info-value">
                                <i class="fas fa-envelope text-muted me-1"></i>
                                {{ $household->email ?: 'Not provided' }}
                            </p>
                        </div>
                        <div class="col-sm-6">
                            <span class="info-label">Date Created</span>
                            <p class="info-value">
                                <i class="fas fa-calendar-alt text-muted me-1"></i>
                                {{ $household->created_at ? $household->created_at->format('M d, Y h:i A') : 'N/A' }}
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Address & Location Information Card -->
        <div class="col-lg-6">
            <div class="card h-100">
                <div class="card-header">
                    <h6><i class="fas fa-map-marked-alt text-primary"></i> Address & Location</h6>
                </div>
                <div class="card-body">
                    <div class="row g-3">
                        <div class="col-sm-6">
                            <span class="info-label">Sitio</span>
                            <p class="info-value">
                                <i class="fas fa-map-pin text-danger me-1"></i>
                                {{ $sitioName }}
                            </p>
                        </div>
                        <div class="col-sm-6">
                            <span class="info-label">Purok</span>
                            <p class="info-value">
                                <i class="fas fa-layer-group text-muted me-1"></i>
                                {{ $purokName }}
                            </p>
                        </div>
                        <div class="col-sm-6">
                            <span class="info-label">Street / House No.</span>
                            <p class="info-value">
                                {{ trim(($household->address?->house_number ? $household->address->house_number . ' ' : '') . ($household->address?->street ?: '')) ?: 'Not specified' }}
                            </p>
                        </div>
                        <div class="col-sm-6">
                            <span class="info-label">Building / Landmark</span>
                            <p class="info-value">
                                {{ $household->address?->landmark ?: ($household->address?->building_name ?: 'None') }}
                            </p>
                        </div>
                        <div class="col-12">
                            <span class="info-label">Complete Address</span>
                            <p class="info-value text-muted" style="font-size: 13px;">
                                <i class="fas fa-location-arrow text-primary me-1"></i>
                                {{ $household->address?->full_address 
                                    ?: trim(($household->address?->street ? $household->address->street . ', ' : '') . $sitioName . ', Barangay Mambaling, Cebu City, Cebu, 6000') }}
                            </p>
                        </div>
                        <div class="col-sm-4">
                            <span class="info-label">Barangay</span>
                            <p class="info-value">{{ $household->address?->barangay?->barangay_name ?? $household->address?->barangay_name ?? 'Mambaling' }}</p>
                        </div>
                        <div class="col-sm-4">
                            <span class="info-label">City</span>
                            <p class="info-value">{{ $household->address?->barangay?->city?->name ?? 'Cebu City' }}</p>
                        </div>
                        <div class="col-sm-4">
                            <span class="info-label">Province & Region</span>
                            <p class="info-value" style="font-size: 13px;">Cebu (Region VII)</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Household Portal Account & Credentials -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h6><i class="fas fa-user-shield text-primary"></i> Household Portal Account & Credentials</h6>
                </div>
                <div class="card-body">
                    @if($household->user)
                        <div class="row g-3 align-items-center">
                            <div class="col-md-3 col-sm-6">
                                <span class="info-label">Account Name</span>
                                <p class="info-value">{{ $household->user->name }}</p>
                            </div>
                            <div class="col-md-3 col-sm-6">
                                <span class="info-label">Username / Login</span>
                                <p class="info-value font-monospace fw-bold text-primary">{{ $household->user->username }}</p>
                            </div>
                            <div class="col-md-3 col-sm-6">
                                <span class="info-label">Email Address</span>
                                <p class="info-value">{{ $household->user->email ?: 'No email assigned' }}</p>
                            </div>
                            <div class="col-md-3 col-sm-6">
                                <span class="info-label">Password Status</span>
                                @if($household->user->temp_password)
                                    <div class="d-flex align-items-center gap-2">
                                        <span id="show-temp-pwd" class="font-monospace text-danger fw-bold" style="font-size: 14px;">••••••••</span>
                                        <button type="button" class="btn btn-sm btn-outline-secondary py-0 px-2" 
                                                onclick="toggleShowPassword('show-temp-pwd', '{{ $household->user->temp_password }}', this)"
                                                title="Toggle password visibility">
                                            <i class="fas fa-eye-slash"></i>
                                        </button>
                                        <span class="badge bg-warning text-dark" style="font-size: 10px;">Temp Password</span>
                                    </div>
                                @else
                                    <span class="text-success fw-bold" style="font-size: 13px;">
                                        <i class="fas fa-check-circle me-1"></i> Password configured
                                    </span>
                                @endif
                            </div>
                        </div>
                    @else
                        <div class="d-flex align-items-center justify-content-between flex-wrap gap-2">
                            <div class="text-muted">
                                <i class="fas fa-exclamation-triangle text-warning me-1"></i>
                                No resident login account is currently attached to this household.
                            </div>
                            @if(auth()->user()?->canManageAccounts())
                                <a href="{{ route('admin.accounts.create', ['household_id' => $household->household_id]) }}" class="btn btn-primary btn-sm">
                                    <i class="fas fa-user-plus me-1"></i> Create Household Login
                                </a>
                            @endif
                        </div>
                    @endif
                </div>
            </div>
        </div>
    </div>

    <!-- Section B: Household Members Table -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center flex-wrap gap-2">
                    <h6>
                        <i class="fas fa-users text-primary"></i>
                        Registered Household Members ({{ $household->members->count() }})
                    </h6>
                    @if(!$household->trashed())
                        <a href="{{ route('admin.residents.create', $household) }}" class="btn btn-primary btn-sm">
                            <i class="fas fa-user-plus me-1"></i> Add Member
                        </a>
                    @endif
                </div>

                <div class="table-responsive">
                    @if($household->members->count() > 0)
                        <table class="table member-table mb-0">
                            <thead>
                                <tr>
                                    <th>Resident</th>
                                    <th>Relationship to Head</th>
                                    <th>Sex</th>
                                    <th>Age</th>
                                    <th>Date of Birth</th>
                                    <th>Civil Status</th>
                                    <th>Socio-Economic</th>
                                    <th>Special / Vulnerability</th>
                                    <th class="text-center">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($household->members as $member)
                                    @php
                                        $isHead = !empty($member->is_household_head) || strtolower($member->relation ?? '') === 'head';
                                        $initials = strtoupper(substr($member->first_name ?: $member->name ?: 'M', 0, 1) . substr($member->last_name ?: '', 0, 1));
                                    @endphp
                                    <tr @if($isHead) style="background: #f8fbff;" @endif>
                                        <td>
                                            <div class="d-flex align-items-center gap-3">
                                                <div class="member-avatar {{ $isHead ? 'is-head' : '' }}">
                                                    @if($isHead)
                                                        <i class="fas fa-crown text-warning" style="font-size: 13px;"></i>
                                                    @else
                                                        {{ $initials ?: 'R' }}
                                                    @endif
                                                </div>
                                                <div>
                                                    <div class="fw-bold" style="color: #1a3a5c;">
                                                        {{ $member->name }}
                                                        @if($isHead)
                                                            <span class="badge bg-primary ms-1" style="font-size: 10px;">
                                                                <i class="fas fa-crown text-warning me-1"></i> Head
                                                            </span>
                                                        @endif
                                                    </div>
                                                    <small class="text-muted font-monospace" style="font-size: 11px;">
                                                        {{ $member->member_id }}
                                                    </small>
                                                </div>
                                            </div>
                                        </td>
                                        <td>
                                            @if($isHead)
                                                <span class="badge bg-primary px-2 py-1">Head of Household</span>
                                            @else
                                                <span class="badge bg-light text-dark border px-2 py-1">
                                                    {{ $member->relation ?: 'Member' }}
                                                </span>
                                            @endif
                                        </td>
                                        <td>
                                            @if(strtoupper($member->sex ?? '') === 'M' || strtolower($member->gender ?? '') === 'male')
                                                <span class="text-primary fw-semibold"><i class="fas fa-mars me-1"></i> Male</span>
                                            @elseif(strtoupper($member->sex ?? '') === 'F' || strtolower($member->gender ?? '') === 'female')
                                                <span class="text-danger fw-semibold"><i class="fas fa-venus me-1"></i> Female</span>
                                            @else
                                                <span class="text-muted">{{ $member->gender ?: ($member->sex ?: 'N/A') }}</span>
                                            @endif
                                        </td>
                                        <td>
                                            @if($member->age !== null)
                                                <strong style="color: #1a2d42;">{{ $member->age }}</strong> <small class="text-muted">yrs</small>
                                            @else
                                                <span class="text-muted">N/A</span>
                                            @endif
                                        </td>
                                        <td>
                                            {{ $member->birth_date ? $member->birth_date->format('M d, Y') : 'N/A' }}
                                        </td>
                                        <td>
                                            {{ $member->civil_status ?: 'N/A' }}
                                        </td>
                                        <td>
                                            <small class="d-block text-dark fw-semibold">
                                                {{ $member->occupation ?: 'No occupation recorded' }}
                                            </small>
                                            @if($member->education_level)
                                                <small class="text-muted d-block" style="font-size: 11px;">
                                                    {{ $member->education_level }}
                                                </small>
                                            @endif
                                        </td>
                                        <td>
                                            <div class="d-flex gap-1 flex-wrap">
                                                @if($member->is_senior || ($member->age !== null && $member->age >= 60))
                                                    <span class="badge bg-info text-dark" style="font-size: 10px;">Senior (60+)</span>
                                                @endif
                                                @if($member->is_pwd)
                                                    <span class="badge bg-warning text-dark" style="font-size: 10px;">PWD</span>
                                                @endif
                                                @if($member->is_pregnant)
                                                    <span class="badge bg-danger text-white" style="font-size: 10px;">Pregnant</span>
                                                @endif
                                                @if($member->age !== null && $member->age < 18)
                                                    <span class="badge bg-secondary text-white" style="font-size: 10px;">Minor (<18)</span>
                                                @endif
                                                @if(!$member->is_pwd && !$member->is_pregnant && !($member->is_senior || ($member->age !== null && $member->age >= 60)) && !($member->age !== null && $member->age < 18))
                                                    <span class="text-muted" style="font-size: 12px;">Standard</span>
                                                @endif
                                            </div>
                                        </td>
                                        <td class="text-center text-nowrap">
                                            <div class="d-flex gap-1 justify-content-center">
                                                <a href="{{ route('admin.residents.edit', $member) }}"
                                                   class="btn btn-warning btn-sm py-1 px-2" title="Edit Resident">
                                                    <i class="fas fa-edit"></i>
                                                </a>
                                                @if(auth()->user()?->canDeleteHouseholds())
                                                    <form action="{{ route('admin.residents.destroy', $member) }}"
                                                          method="POST" class="d-inline">
                                                        @csrf
                                                        @method('DELETE')
                                                        <button type="submit" class="btn btn-outline-danger btn-sm py-1 px-2"
                                                                onclick="return confirm('Are you sure you want to remove {{ $member->name }} from this household?')" 
                                                                title="Remove Resident">
                                                            <i class="fas fa-trash"></i>
                                                        </button>
                                                    </form>
                                                @endif
                                            </div>
                                        </td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>
                    @else
                        <div class="p-5 text-center text-muted">
                            <i class="fas fa-users-slash fa-3x text-muted mb-3 d-block" style="opacity: .4;"></i>
                            <h6 class="fw-bold text-secondary">No members registered under this household</h6>
                            <p class="small text-muted mb-3">Add the first household member to begin tracking residents.</p>
                            @if(!$household->trashed())
                                <a href="{{ route('admin.residents.create', $household) }}" class="btn btn-primary btn-sm">
                                    <i class="fas fa-user-plus me-1"></i> Add First Resident
                                </a>
                            @endif
                        </div>
                    @endif
                </div>
            </div>
        </div>
    </div>
</div>

<script>
function toggleShowPassword(spanId, actualPassword, btn) {
    const span = document.getElementById(spanId);
    const icon = btn.querySelector('i');
    if (span.textContent === '••••••••') {
        span.textContent = actualPassword;
        icon.classList.remove('fa-eye-slash');
        icon.classList.add('fa-eye');
    } else {
        span.textContent = '••••••••';
        icon.classList.remove('fa-eye');
        icon.classList.add('fa-eye-slash');
    }
}
</script>
@endsection
