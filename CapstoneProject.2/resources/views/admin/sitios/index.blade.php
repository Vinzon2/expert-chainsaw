@extends('layouts.admin')

@section('page_title', 'Sitios & Puroks')
@section('page_icon')
    <i class="fas fa-map-location-dot"></i>
@endsection

@push('styles')
<style>
    .st-sitios .stats-card {
        border-radius: 12px;
        border: 1px solid #d8e0e8;
        background: #ffffff;
        padding: 18px 22px;
        box-shadow: 0 2px 10px rgba(23,43,77,.05);
        display: flex;
        align-items: center;
        gap: 16px;
    }
    .st-sitios .stats-card .stats-icon {
        width: 48px;
        height: 48px;
        border-radius: 12px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 20px;
    }
    .st-sitios .stats-card.primary .stats-icon { background: #e8f0fb; color: #1a3a5c; }
    .st-sitios .stats-card.success .stats-icon { background: #e8f7f0; color: #159962; }
    .st-sitios .stats-card.info .stats-icon { background: #f0f4f8; color: #3b82f6; }

    .st-sitios .sitio-card {
        border-radius: 12px;
        border: 1px solid #e2eaf1;
        background: #ffffff;
        box-shadow: 0 2px 10px rgba(15,35,56,.04);
        margin-bottom: 20px;
        overflow: hidden;
        transition: transform 0.15s ease, box-shadow 0.15s ease;
    }
    .st-sitios .sitio-card:hover {
        box-shadow: 0 6px 18px rgba(15,35,56,.08);
    }
    .st-sitios .sitio-header {
        background: #f8fafc;
        border-bottom: 1px solid #ebecf0;
        padding: 16px 20px;
        display: flex;
        align-items: center;
        justify-content: space-between;
        flex-wrap: wrap;
        gap: 12px;
    }
    .st-sitios .sitio-title {
        font-size: 16px;
        font-weight: 700;
        color: #1a3a5c;
        margin: 0;
        display: flex;
        align-items: center;
        gap: 8px;
    }
    .st-sitios .purok-tag {
        display: inline-flex;
        align-items: center;
        gap: 8px;
        background: #f1f5f9;
        color: #334155;
        border: 1px solid #e2e8f0;
        border-radius: 20px;
        padding: 5px 12px;
        font-size: 12.5px;
        font-weight: 600;
        margin: 4px;
        transition: all 0.15s ease;
    }
    .st-sitios .purok-tag:hover {
        background: #e2e8f0;
        border-color: #cbd5e1;
    }

    /* Dark Mode Support for Sitios & Puroks */
    html[data-theme="dark"] .st-sitios .stats-card {
        background: #2a3b50 !important;
        border-color: #3b4c61 !important;
    }
    html[data-theme="dark"] .st-sitios .stats-card .stats-card-label {
        color: #9cb1c9 !important;
    }
    html[data-theme="dark"] .st-sitios .stats-card .stats-card-value {
        color: #ffffff !important;
    }
    html[data-theme="dark"] .st-sitios .stats-card.success .stats-card-value {
        color: #34d399 !important;
    }
    html[data-theme="dark"] .st-sitios .stats-card.primary .stats-icon {
        background: #1e3a58 !important;
        color: #60a5fa !important;
    }
    html[data-theme="dark"] .st-sitios .stats-card.success .stats-icon {
        background: #173d2f !important;
        color: #34d399 !important;
    }
    html[data-theme="dark"] .st-sitios .sitio-card {
        background: #2a3b50 !important;
        border-color: #3b4c61 !important;
    }
    html[data-theme="dark"] .st-sitios .sitio-header {
        background: #31445a !important;
        border-color: #3b4c61 !important;
    }
    html[data-theme="dark"] .st-sitios .sitio-title {
        color: #f0f4f8 !important;
    }
    html[data-theme="dark"] .st-sitios .badge-purok-count {
        background: #274361 !important;
        color: #c6e1ff !important;
        border: 1px solid #3d5a7d !important;
    }
    html[data-theme="dark"] .st-sitios .badge-household-count {
        background: #24374c !important;
        color: #cbd5e1 !important;
        border: 1px solid #3b4f66 !important;
    }
    html[data-theme="dark"] .st-sitios .purok-tag {
        background: #31445a !important;
        color: #e2eaf1 !important;
        border-color: #3b4c61 !important;
    }
    html[data-theme="dark"] .st-sitios .purok-tag:hover {
        background: #3b506a !important;
        border-color: #556c88 !important;
    }
    html[data-theme="dark"] .st-sitios .purok-tag i {
        color: #9cb1c9 !important;
    }
    html[data-theme="dark"] .st-sitios .purok-tag button i {
        color: #c6e1ff !important;
    }
</style>
@endpush

@section('content')
<div class="st-sitios container-fluid px-0">

    {{-- Top Heading & Actions --}}
    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-4 pb-3 border-bottom">
        <div>
            <h4 class="mb-1 fw-bold" style="color: #091e42;">Sitio & Purok Directory</h4>
            <small class="text-muted" style="font-size: 13px;"><i class="fas fa-map-marker-alt me-1"></i> Barangay {{ $barangay->barangay_name }}</small>
        </div>
        <div class="d-flex align-items-center gap-2">
            <button type="button" class="btn btn-primary btn-sm d-flex align-items-center gap-2 px-3 py-2"
                    data-bs-toggle="modal" data-bs-target="#addSitioModal"
                    style="background: #1a3a5c; border-color: #1a3a5c; border-radius: 8px; font-weight: 600;">
                <i class="fas fa-plus"></i>
                <span>Add New Sitio</span>
            </button>
        </div>
    </div>

    {{-- Stats Row --}}
    <div class="row g-3 mb-4">
        <div class="col-md-6 col-sm-6">
            <div class="stats-card primary">
                <div class="stats-icon"><i class="fas fa-map-pin"></i></div>
                <div>
                    <div class="stats-card-label" style="font-size: 12px; font-weight: 700; text-transform: uppercase; color: #64748b;">Sitios in Mambaling</div>
                    <div class="stats-card-value" style="font-size: 26px; font-weight: 800; color: #1a3a5c;">{{ $totalSitios }}</div>
                </div>
            </div>
        </div>
        <div class="col-md-6 col-sm-6">
            <div class="stats-card success">
                <div class="stats-icon"><i class="fas fa-layer-group"></i></div>
                <div>
                    <div class="stats-card-label" style="font-size: 12px; font-weight: 700; text-transform: uppercase; color: #64748b;">Total Puroks</div>
                    <div class="stats-card-value" style="font-size: 26px; font-weight: 800; color: #159962;">{{ $totalPuroks }}</div>
                </div>
            </div>
        </div>
    </div>

    {{-- Search Form --}}
    <div class="card mb-4" style="background: white; border-radius: 12px; border: 1px solid #e2e8f0; box-shadow: 0 1px 4px rgba(0,0,0,0.04);">
        <div class="card-body p-3">
            <form method="GET" action="{{ route('admin.sitios.index') }}" class="row g-2 align-items-center">
                <div class="col-md-9">
                    <div class="input-group">
                        <span class="input-group-text bg-light border-end-0" style="color: #64748b;">
                            <i class="fas fa-search"></i>
                        </span>
                        <input type="text" name="search" class="form-control border-start-0"
                                placeholder="Search sitio by name..."
                                value="{{ $search }}">
                    </div>
                </div>
                <div class="col-md-3 d-flex gap-2">
                    <button type="submit" class="btn btn-primary flex-grow-1" style="background: #1a3a5c; border-color: #1a3a5c;">
                        Search
                    </button>
                    @if($search !== '')
                        <a href="{{ route('admin.sitios.index') }}" class="btn btn-secondary">
                            Reset
                        </a>
                    @endif
                </div>
            </form>
        </div>
    </div>

    {{-- Sitios List --}}
    <div class="row">
        @forelse($sitios as $sitio)
            <div class="col-12">
                <div class="sitio-card">
                    <div class="sitio-header">
                        <div class="d-flex align-items-center gap-3">
                            <h5 class="sitio-title">
                                <i class="fas fa-location-dot" style="color: #1db87e;"></i>
                                {{ $sitio->sitio_name }}
                            </h5>
                            <span class="badge badge-purok-count" style="background: #e8f0fb; color: #1a3a5c; font-weight: 600;">
                                {{ $sitio->puroks->count() }} {{ Str::plural('Purok', $sitio->puroks->count()) }}
                            </span>
                            <span class="badge badge-household-count" style="background: #eef2f6; color: #475569; font-weight: 500;">
                                {{ $sitio->households_count }} {{ Str::plural('Household', $sitio->households_count) }}
                            </span>
                        </div>

                        <div class="d-flex align-items-center gap-2">
                            <button type="button" class="btn btn-sm btn-outline-success"
                                    data-bs-toggle="modal" data-bs-target="#addPurokModal{{ $sitio->sitio_id }}">
                                <i class="fas fa-plus me-1"></i> Add Purok
                            </button>
                            <button type="button" class="btn btn-sm btn-outline-secondary"
                                    data-bs-toggle="modal" data-bs-target="#editSitioModal{{ $sitio->sitio_id }}" title="Rename Sitio">
                                <i class="fas fa-edit"></i> Rename
                            </button>
                            @if(auth()->user()?->canDeleteSitios())
                                @if($sitio->households_count === 0)
                                    <form action="{{ route('admin.sitios.destroy', $sitio) }}" method="POST" class="d-inline"
                                          onsubmit="return confirm('Are you sure you want to delete Sitio \'{{ $sitio->sitio_name }}\'?');">
                                        @csrf
                                        @method('DELETE')
                                        <button type="submit" class="btn btn-sm btn-outline-danger" title="Delete Sitio">
                                            <i class="fas fa-trash"></i>
                                        </button>
                                    </form>
                                @else
                                    <button type="button" class="btn btn-sm btn-outline-secondary opacity-50" disabled
                                            title="Cannot delete: has registered households">
                                        <i class="fas fa-trash"></i>
                                    </button>
                                @endif
                            @endif
                        </div>
                    </div>

                    <div class="card-body p-3">
                        <div class="mb-1 text-muted" style="font-size: 12px; font-weight: 600; text-transform: uppercase;">
                            Associated Puroks:
                        </div>
                        <div class="d-flex flex-wrap align-items-center gap-1">
                            @forelse($sitio->puroks as $purok)
                                <span class="purok-tag">
                                    <i class="fas fa-hashtag text-muted" style="font-size: 10px;"></i>
                                    {{ $purok->purok_name }}
                                    <button type="button" class="btn btn-link p-0 text-secondary ms-1"
                                            data-bs-toggle="modal" data-bs-target="#editPurokModal{{ $purok->purok_id }}"
                                            style="font-size: 11px; text-decoration: none;" title="Edit Purok">
                                        <i class="fas fa-pen"></i>
                                    </button>
                                    @if(auth()->user()?->canDeleteSitios())
                                        <form action="{{ route('admin.puroks.destroy', $purok) }}" method="POST" class="d-inline"
                                              onsubmit="return confirm('Delete {{ $purok->purok_name }}?');">
                                            @csrf
                                            @method('DELETE')
                                            <button type="submit" class="btn btn-link p-0 text-danger ms-1"
                                                    style="font-size: 11px; text-decoration: none;" title="Delete Purok">
                                                <i class="fas fa-times"></i>
                                            </button>
                                        </form>
                                    @endif
                                </span>
                            @empty
                                <span class="text-muted fst-italic" style="font-size: 13px;">
                                    No puroks added yet under this sitio.
                                </span>
                            @endforelse
                        </div>
                    </div>
                </div>
            </div>
        @empty
            <div class="col-12">
                <div class="card p-5 text-center text-muted">
                    <i class="fas fa-inbox fa-3x mb-3" style="color: #cbd5e1;"></i>
                    <h6>No Sitios Found</h6>
                    <p class="mb-0">Add a sitio or reset your search query.</p>
                </div>
            </div>
        @endforelse
    </div>
</div>

{{-- ══════════════════════════════════════════════════════════════════════════
     MODALS (Placed at root level outside cards to prevent backdrop clipping)
     ══════════════════════════════════════════════════════════════════════════ --}}

@foreach($sitios as $sitio)
    {{-- Edit Sitio Modal --}}
    <div class="modal fade" id="editSitioModal{{ $sitio->sitio_id }}" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <form action="{{ route('admin.sitios.update', $sitio) }}" method="POST">
                    @csrf
                    @method('PUT')
                    <div class="modal-header">
                        <h5 class="modal-title fs-6 fw-bold">Rename Sitio</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label for="sitio_name_{{ $sitio->sitio_id }}" class="form-label">Sitio Name <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" id="sitio_name_{{ $sitio->sitio_id }}"
                                   name="sitio_name" value="{{ old('sitio_name', $sitio->sitio_name) }}" required maxlength="150">
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" class="btn btn-primary btn-sm" style="background:#1a3a5c; border-color:#1a3a5c;">Save Changes</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    {{-- Add Purok Modal --}}
    <div class="modal fade" id="addPurokModal{{ $sitio->sitio_id }}" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <form action="{{ route('admin.sitios.puroks.store', $sitio) }}" method="POST">
                    @csrf
                    <div class="modal-header">
                        <h5 class="modal-title fs-6 fw-bold">Add Purok to {{ $sitio->sitio_name }}</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label for="new_purok_{{ $sitio->sitio_id }}" class="form-label">Purok Name <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" id="new_purok_{{ $sitio->sitio_id }}"
                                   name="purok_name" placeholder="e.g. Purok 5" required maxlength="100">
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" class="btn btn-success btn-sm">Add Purok</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    {{-- Edit Purok Modals --}}
    @foreach($sitio->puroks as $purok)
        <div class="modal fade" id="editPurokModal{{ $purok->purok_id }}" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">
                    <form action="{{ route('admin.puroks.update', $purok) }}" method="POST">
                        @csrf
                        @method('PUT')
                        <div class="modal-header">
                            <h5 class="modal-title fs-6 fw-bold">Edit Purok Name</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                        </div>
                        <div class="modal-body">
                            <div class="mb-3">
                                <label class="form-label">Sitio</label>
                                <input type="text" class="form-control" value="{{ $sitio->sitio_name }}" disabled>
                            </div>
                            <div class="mb-3">
                                <label for="purok_name_{{ $purok->purok_id }}" class="form-label">Purok Name <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" id="purok_name_{{ $purok->purok_id }}"
                                       name="purok_name" value="{{ old('purok_name', $purok->purok_name) }}" required maxlength="100">
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">Cancel</button>
                            <button type="submit" class="btn btn-primary btn-sm" style="background:#1a3a5c; border-color:#1a3a5c;">Save Changes</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    @endforeach
@endforeach

{{-- Add Sitio Modal --}}
<div class="modal fade" id="addSitioModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="{{ route('admin.sitios.store') }}" method="POST">
                @csrf
                <div class="modal-header">
                    <h5 class="modal-title fs-6 fw-bold">Add New Sitio</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Barangay</label>
                        <input type="text" class="form-control" value="Barangay {{ $barangay->barangay_name }}" disabled>
                    </div>
                    <div class="mb-3">
                        <label for="new_sitio_name" class="form-label">Sitio Name <span class="text-danger">*</span></label>
                        <input type="text" class="form-control" id="new_sitio_name"
                               name="sitio_name" placeholder="e.g. Sitio Bag-ong Dalan" required maxlength="150">
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary btn-sm" style="background:#1a3a5c; border-color:#1a3a5c;">Create Sitio</button>
                </div>
            </form>
        </div>
    </div>
</div>
@endsection
