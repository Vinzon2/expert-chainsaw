@extends('layouts.admin')

@section('page_title', 'Households')
@section('page_icon')
    <i class="fas fa-home"></i>
@endsection

@push('styles')
<style>
    .st-households .records-heading {
        gap: 18px;
        align-items: center !important;
    }
    .st-households .records-title {
        color: #1a3a5c !important;
        font-size: 20px;
        font-weight: 750 !important;
        letter-spacing: -.35px;
    }
    .st-households .records-card {
        border: 1px solid #e2eaf1 !important;
        border-radius: 14px !important;
        box-shadow: 0 4px 16px rgba(15,35,56,.055) !important;
    }
    .st-households .filter-card .card-body { padding: 22px !important; }
    .st-households .household-table th {
        padding: 14px 16px !important;
        background: #f4f7fa !important;
        color: #536477 !important;
        border-bottom: 1px solid #e3eaf1 !important;
        font-size: 11px;
        letter-spacing: .45px;
        text-transform: uppercase;
    }
    .st-households .household-table td {
        padding: 14px 16px !important;
        border-bottom: 1px solid #edf1f5;
        color: #293b4d;
    }
    .st-households .household-table tbody tr:hover { background: #f7fafc; }
    .st-households .household-table .btn {
        min-width: 34px;
        border-radius: 7px;
    }
    .st-households .empty-records {
        padding: 58px 20px !important;
        color: #607184 !important;
    }
    .st-households .empty-records h5 {
        color: #1a3a5c !important;
        font-weight: 700;
    }
    .st-households .empty-records p { color: #6b7c8d !important; }
    @media (max-width: 768px) {
        .st-households .records-title { font-size: 18px; }
        .st-households .filter-card .card-body { padding: 16px !important; }
    }
</style>
@endpush

@section('content')
<div class="st-households">
<div class="row mb-3">
    <div class="col-12">
        <div class="records-heading" style="display: flex; justify-content: space-between; align-items: center;">
            <h5 class="records-title" style="margin: 0; font-weight: 600; color: #333;">
                @if($status === 'archived')
                    Archived Households ({{ $households->total() }})
                @elseif($status === 'walk_in')
                    Provisional Households — EvaTrack ({{ $households->total() }})
                @else
                    Active Households ({{ $households->total() }})
                @endif
            </h5>
            <div style="display: flex; gap: 10px; flex-wrap: wrap;">
                <a href="{{ route('admin.households.create') }}" class="btn btn-primary">
                    <i class="fas fa-pen"></i> Manual Entry
                </a>
                <a href="{{ route('csv.upload') }}" class="btn btn-success">
                    <i class="fas fa-file-csv"></i> Upload CSV
                </a>
            </div>
        </div>
    </div>
</div>

<!-- Active / Provisional (EvaTrack) / Archived Status Tabs -->
<ul class="nav nav-pills mb-3" style="gap: 8px;">
    <li class="nav-item">
        <a class="nav-link {{ !in_array($status, ['archived', 'walk_in']) ? 'active' : 'bg-light text-dark' }}" 
           href="{{ route('admin.households.index', array_filter([
               'status' => 'active',
               'active_search' => $filters['active_search'] ?? null,
               'walk_in_search' => $filters['walk_in_search'] ?? null,
               'archived_search' => $filters['archived_search'] ?? null,
               'active_sitio_id' => $filters['active_sitio_id'] ?? null,
               'archived_sitio_id' => $filters['archived_sitio_id'] ?? null,
           ])) }}"
           style="border-radius: 8px; font-weight: 600; font-size: 13px;">
            <i class="fas fa-check-circle me-1"></i> Active Households ({{ $activeCount }})
        </a>
    </li>
    <li class="nav-item">
        <a class="nav-link {{ $status === 'walk_in' ? 'active bg-warning text-dark' : 'bg-light text-dark' }}" 
           href="{{ route('admin.households.index', array_filter([
               'status' => 'walk_in',
               'active_search' => $filters['active_search'] ?? null,
               'walk_in_search' => $filters['walk_in_search'] ?? null,
               'archived_search' => $filters['archived_search'] ?? null,
               'active_sitio_id' => $filters['active_sitio_id'] ?? null,
               'archived_sitio_id' => $filters['archived_sitio_id'] ?? null,
           ])) }}"
           style="border-radius: 8px; font-weight: 600; font-size: 13px;">
            <i class="fas fa-clipboard-check me-1"></i> Provisional (EvaTrack) ({{ $walkInCount ?? 0 }})
        </a>
    </li>
    <li class="nav-item">
        <a class="nav-link {{ $status === 'archived' ? 'active bg-secondary' : 'bg-light text-secondary' }}" 
           href="{{ route('admin.households.index', array_filter([
               'status' => 'archived',
               'active_search' => $filters['active_search'] ?? null,
               'walk_in_search' => $filters['walk_in_search'] ?? null,
               'archived_search' => $filters['archived_search'] ?? null,
               'active_sitio_id' => $filters['active_sitio_id'] ?? null,
               'archived_sitio_id' => $filters['archived_sitio_id'] ?? null,
           ])) }}"
           style="border-radius: 8px; font-weight: 600; font-size: 13px;">
            <i class="fas fa-archive me-1"></i> Archived ({{ $archivedCount }})
        </a>
    </li>
</ul>

<!-- Filters -->
<div class="card records-card filter-card mb-4" style="background: white; border-radius: 12px; box-shadow: 0 2px 12px rgba(0,0,0,0.08); border: none;">
    <div class="card-body" style="padding: 20px;">
        <form method="GET" action="{{ route('admin.households.index') }}" class="row g-3">
            <input type="hidden" name="status" value="{{ $status }}">

            @if($status === 'walk_in')
                @if(!empty($filters['active_search']))
                    <input type="hidden" name="active_search" value="{{ $filters['active_search'] }}">
                @endif
                @if(!empty($filters['archived_search']))
                    <input type="hidden" name="archived_search" value="{{ $filters['archived_search'] }}">
                @endif

                <div class="col-md-9">
                    <input type="text" name="walk_in_search" class="form-control" 
                           placeholder="Search provisional households by NHH-XXXX-XXXXX ID or family name..."
                           value="{{ $filters['walk_in_search'] ?? '' }}">
                </div>

                <div class="col-md-3">
                    <div style="display: flex; gap: 10px;">
                        <button type="submit" class="btn btn-primary flex-grow-1">
                            <i class="fas fa-search"></i> Search
                        </button>
                        <a href="{{ route('admin.households.index', ['status' => 'walk_in']) }}" class="btn btn-secondary">
                            <i class="fas fa-redo"></i> Reset
                        </a>
                    </div>
                </div>
            @elseif($status === 'archived')
                @if(!empty($filters['active_search']))
                    <input type="hidden" name="active_search" value="{{ $filters['active_search'] }}">
                @endif
                @if(!empty($filters['active_sitio_id']))
                    <input type="hidden" name="active_sitio_id" value="{{ $filters['active_sitio_id'] }}">
                @endif

                <div class="col-md-5">
                    <input type="text" name="archived_search" class="form-control" 
                           placeholder="Search archived households by ID or name..."
                           value="{{ $filters['archived_search'] ?? '' }}">
                </div>

                <div class="col-md-4">
                    <select name="archived_sitio_id" class="form-select">
                        <option value="">-- All Sitios in Mambaling --</option>
                        @if(isset($sitios) && $sitios->count() > 0)
                            @foreach($sitios as $sitio)
                                <option value="{{ $sitio->sitio_id }}"
                                    {{ ($filters['archived_sitio_id'] ?? '') == $sitio->sitio_id ? 'selected' : '' }}>
                                    {{ $sitio->sitio_name }}
                                </option>
                            @endforeach
                        @endif
                    </select>
                </div>

                <div class="col-md-3">
                    <div style="display: flex; gap: 10px;">
                        <button type="submit" class="btn btn-primary flex-grow-1">
                            <i class="fas fa-search"></i> Search Archived
                        </button>
                        <a href="{{ route('admin.households.index', array_filter([
                            'status' => 'archived',
                            'active_search' => $filters['active_search'] ?? null,
                            'active_sitio_id' => $filters['active_sitio_id'] ?? null,
                        ])) }}" class="btn btn-secondary">
                            <i class="fas fa-redo"></i> Reset
                        </a>
                    </div>
                </div>
            @else
                @if(!empty($filters['archived_search']))
                    <input type="hidden" name="archived_search" value="{{ $filters['archived_search'] }}">
                @endif
                @if(!empty($filters['archived_sitio_id']))
                    <input type="hidden" name="archived_sitio_id" value="{{ $filters['archived_sitio_id'] }}">
                @endif

                <div class="col-md-5">
                    <input type="text" name="active_search" class="form-control" 
                           placeholder="Search active households by ID or name..."
                           value="{{ $filters['active_search'] ?? '' }}">
                </div>

                <div class="col-md-4">
                    <select name="active_sitio_id" class="form-select">
                        <option value="">-- All Sitios in Mambaling --</option>
                        @if(isset($sitios) && $sitios->count() > 0)
                            @foreach($sitios as $sitio)
                                <option value="{{ $sitio->sitio_id }}"
                                    {{ ($filters['active_sitio_id'] ?? '') == $sitio->sitio_id ? 'selected' : '' }}>
                                    {{ $sitio->sitio_name }}
                                </option>
                            @endforeach
                        @endif
                    </select>
                </div>

                <div class="col-md-3">
                    <div style="display: flex; gap: 10px;">
                        <button type="submit" class="btn btn-primary flex-grow-1">
                            <i class="fas fa-search"></i> Search Active
                        </button>
                        <a href="{{ route('admin.households.index', array_filter([
                            'status' => 'active',
                            'archived_search' => $filters['archived_search'] ?? null,
                            'archived_sitio_id' => $filters['archived_sitio_id'] ?? null,
                        ])) }}" class="btn btn-secondary">
                            <i class="fas fa-redo"></i> Reset
                        </a>
                    </div>
                </div>
            @endif
        </form>
    </div>
</div>

<!-- Households Table -->
<div class="card records-card">
    <div class="table-responsive">
        @if($households->count() > 0)
            <table class="table household-table" style="margin: 0;">
                <thead>
                    <tr style="background-color: #f8f9fa; border-bottom: 2px solid #dee2e6;">
                        <th style="font-weight: 600; color: #333; padding: 15px; white-space: nowrap;">Household ID</th>
                        <th style="font-weight: 600; color: #333; padding: 15px; white-space: nowrap;">Name</th>
                        <th style="font-weight: 600; color: #333; padding: 15px; white-space: nowrap;">Sitio / Location</th>
                        <th style="font-weight: 600; color: #333; padding: 15px; white-space: nowrap;">Members</th>
                        <th style="font-weight: 600; color: #333; padding: 15px; white-space: nowrap;">Contact</th>
                        <th style="font-weight: 600; color: #333; padding: 15px; white-space: nowrap;">Temporary Password</th>
                        <th style="font-weight: 600; color: #333; padding: 15px; text-align: center; white-space: nowrap;">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach($households as $household)
                        <tr style="border-bottom: 1px solid #f1f1f1;">
                            <td style="padding: 15px; vertical-align: middle;">
                                @php
                                    $isWalkIn = str_starts_with(strtoupper((string) $household->household_id), 'NHH-')
                                        || str_starts_with(strtoupper((string) $household->household_code), 'NHH-')
                                        || empty($household->address_id);
                                    $displayId = str_starts_with(strtoupper((string) $household->household_id), 'NHH-')
                                        ? strtoupper($household->household_id)
                                        : ($isWalkIn ? ('NHH-' . date('Y') . '-' . strtoupper(substr(preg_replace('/[^A-Za-z0-9]/', '', $household->household_id), -6))) : $household->household_id);
                                @endphp
                                <strong style="color: #333;" class="font-monospace">{{ $displayId }}</strong>
                                @if($isWalkIn)
                                    <span class="badge bg-warning text-dark ms-1" style="font-size: 10px;">
                                        <i class="fas fa-clipboard-check me-1"></i>Provisional (EvaTrack)
                                    </span>
                                @endif
                                @if($household->trashed())
                                    <span class="badge bg-secondary ms-1" style="font-size: 10px;">Archived</span>
                                @endif
                            </td>
                            <td style="padding: 15px; vertical-align: middle;">
                                {{ $household->household_name ?? 'N/A' }}
                            </td>
                            <td style="padding: 15px; vertical-align: middle;">
                                <small style="color: #666;">
                                    {{ $household->address?->sitio?->sitio_name ?? $household->address?->purok_sitio ?? ($isWalkIn ? 'Provisional — EvaTrack (Pending Sitio)' : 'No location') }}
                                </small>
                            </td>
                            <td style="padding: 15px; vertical-align: middle;">
                                <span class="badge" style="background-color: #1a3a5c; color: white;">
                                    {{ $household->members->count() }}
                                </span>
                            </td>
                            <td style="padding: 15px; vertical-align: middle;">
                                <small style="color: #666;">{{ $household->contact_number ?? 'N/A' }}</small>
                            </td>
                            <td style="padding: 15px; vertical-align: middle;">
                                @if($household->user)
                                    @if($household->user->temp_password)
                                        <div class="d-inline-flex align-items-center gap-2">
                                            <span id="pwd-{{ $household->household_id }}" class="font-monospace text-danger fw-bold" style="font-size: 14px;">••••••••</span>
                                            <button type="button" class="btn btn-sm btn-link text-muted p-0" 
                                                    onclick="toggleHouseholdPassword('pwd-{{ $household->household_id }}', '{{ $household->user->temp_password }}', this)"
                                                    title="Toggle password visibility">
                                                <i class="fas fa-eye-slash"></i>
                                            </button>
                                        </div>
                                    @else
                                        <span class="text-success" style="font-size: 13px;"><i class="fas fa-check-circle"></i> Changed</span>
                                    @endif
                                @else
                                    <span class="text-muted" style="font-size: 13px;"><i class="fas fa-user-slash"></i> No Account</span>
                                @endif
                            </td>
                            <td style="padding: 15px; vertical-align: middle; text-align: center; white-space: nowrap;">
                                <div style="display: flex; gap: 8px; justify-content: center; flex-wrap: nowrap;">
                                    <a href="{{ route('admin.households.show', $household) }}"
                                       class="btn btn-info btn-sm text-white" title="View Details">
                                        <i class="fas fa-eye"></i>
                                    </a>
                                    @if($household->trashed())
                                        @if(auth()->user()?->canDeleteHouseholds())
                                            <form action="{{ route('admin.households.restore', $household->household_id) }}"
                                                  method="POST" style="display: inline;">
                                                @csrf
                                                <button type="submit" class="btn btn-success btn-sm"
                                                        onclick="return confirm('Restore this household and its members?')" title="Restore Household">
                                                    <i class="fas fa-trash-restore"></i> Restore
                                                </button>
                                            </form>
                                        @endif
                                        @if(auth()->user()?->canDeleteHouseholds())
                                            <form action="{{ route('admin.households.force-delete', $household->household_id) }}"
                                                  method="POST" style="display: inline;">
                                                @csrf
                                                @method('DELETE')
                                                <button type="submit" class="btn btn-danger btn-sm"
                                                        onclick="return confirm('PERMANENT ACTION: Are you sure you want to permanently delete this household and all its records? This cannot be undone.')" title="Permanently Delete Household">
                                                    <i class="fas fa-trash-alt"></i> Delete
                                                </button>
                                            </form>
                                        @endif
                                    @else
                                        <a href="{{ route('admin.households.edit', $household) }}"
                                           class="btn btn-warning btn-sm" title="Edit">
                                            <i class="fas fa-edit"></i>
                                        </a>
                                        @if(auth()->user()?->canDeleteHouseholds())
                                            <form action="{{ route('admin.households.destroy', $household) }}"
                                                  method="POST" style="display: inline;">
                                                @csrf
                                                @method('DELETE')
                                                <button type="submit" class="btn btn-outline-danger btn-sm"
                                                        onclick="return confirm('Are you sure you want to delete this household?')" title="Delete Household">
                                                    <i class="fas fa-trash"></i>
                                                </button>
                                            </form>
                                        @endif
                                    @endif
                                </div>
                            </td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        @else
            <div class="empty-records" style="padding: 60px 20px; text-align: center;">
                <i class="fas fa-inbox" style="font-size: 48px; color: #ddd; margin-bottom: 20px; display: block;"></i>
                <h5 style="color: #999; margin-bottom: 10px;">
                    @if($status === 'archived')
                        No archived households found
                    @elseif($status === 'walk_in')
                        No provisional EvaTrack households found
                    @else
                        No households found
                    @endif
                </h5>
                <p style="color: #bbb; margin-bottom: 20px;">
                    @if($status === 'archived')
                        Archived households will appear here.
                    @elseif($status === 'walk_in')
                        Households temporarily enrolled on-site in EvaTrack will appear here for census verification.
                    @else
                        Create your first household to get started.
                    @endif
                </p>
                @if($status !== 'archived')
                    <a href="{{ route('admin.households.create') }}" class="btn btn-primary">
                        <i class="fas fa-plus"></i> Add Household
                    </a>
                @endif
            </div>
        @endif
    </div>
</div>

<!-- Pagination -->
<div class="mt-4">
    {{ $households->links('pagination::bootstrap-5') }}
</div>

</div>

<script>
function toggleHouseholdPassword(spanId, actualPassword, btn) {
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
