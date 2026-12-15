@extends('layouts.admin')

@section('page_title', 'Evacuation — EvaTrack')
@section('page_icon')
    <i class="fas fa-building"></i>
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
            <h4 class="mb-0 fw-bold" style="color: #091e42;">Evacuation — EvaTrack</h4>
            <p class="text-muted mb-0" style="font-size: 13px;">
                Evacuation centers, household rosters, and official BDRRMC evacuation operations reports.
            </p>
        </div>
        <div class="d-flex align-items-center gap-2">
            <button type="button" class="btn btn-primary btn-sm" data-bs-toggle="modal" data-bs-target="#requestEvacuationReportModal" style="border-radius: 6px;">
                <i class="fas fa-file-circle-plus me-1"></i> Request Report
            </button>
            <a href="{{ route('admin.reports.index') }}" class="btn btn-outline-secondary btn-sm" style="border-radius: 6px;">
                <i class="fas fa-arrow-left me-1"></i> Back to Reports
            </a>
        </div>
    </div>

    @if(!empty($evatrackError))
        <div class="alert alert-light border d-flex align-items-start gap-2 mb-4" style="border-radius: 8px; background: #fffcf5;">
            <i class="fas fa-circle-exclamation text-warning mt-1"></i>
            <div style="font-size: 13px;">
                <span class="fw-semibold text-dark">EvaTrack Reports Connection Note:</span>
                <span class="text-muted">{{ $evatrackError }} Configure the host origin and key in <code style="font-size: 12px;">.env</code> (currently: <code style="font-size: 12px;">{{ config('services.evatrack.base_url') }}</code>).</span>
            </div>
        </div>
    @endif

    @include('admin.reports.generated-report-list', ['reportType' => 'evacuation'])
</div>

<!-- Modal: Request Report from EvaTrack -->
<div class="modal fade" id="requestEvacuationReportModal" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-labelledby="requestEvacuationReportModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content border-0 shadow">
            <div class="modal-header border-bottom pb-3" style="background: #f8fafc;">
                <div>
                    <h5 class="modal-title fw-bold text-dark" id="requestEvacuationReportModalLabel">
                        <i class="fas fa-file-circle-plus text-primary me-2"></i>Request BDRRMC Evacuation Report
                    </h5>
                    <p class="text-muted mb-0" style="font-size: 13px;">
                        Select a disaster event, scope, and sections to generate an official EvaTrack report.
                    </p>
                </div>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>

            <form method="POST" action="{{ route('admin.reports.evacuation-request') }}" id="evatrackReportRequestForm">
                @csrf
                <div class="modal-body p-4">
                    @if(!empty($evatrackOptions) && !empty($evatrackOptions['events']))
                        <!-- Disaster Event Selection -->
                        <div class="mb-3">
                            <label for="evatrack_event_id" class="form-label fw-semibold text-dark" style="font-size: 13px;">
                                Disaster Event <span class="text-danger">*</span>
                            </label>
                            <select class="form-select" id="evatrack_event_id" name="event_id" required>
                                <option value="all" data-name="All Disaster Events">All Disaster Events (Consolidated)</option>
                                @foreach($evatrackOptions['events'] as $event)
                                    <option
                                        value="{{ $event['event_id'] }}"
                                        data-name="{{ $event['name'] ?? $event['event_id'] }}"
                                        @if(!empty($event['is_active'])) selected @endif
                                    >
                                        {{ $event['name'] ?? $event['event_id'] }} ({{ !empty($event['is_active']) ? 'Active' : 'Ended' }})@if(!empty($event['severity'])) — {{ $event['severity'] }}@endif
                                    </option>
                                @endforeach
                            </select>
                            <input type="hidden" name="event_name" id="evatrack_event_name" value="">
                            <div class="form-text" style="font-size: 11px;">
                                Loaded dynamically from EvaTrack (<code style="font-size: 11px;">/api/v1/external/reports/options</code>).
                            </div>
                        </div>

                        <!-- Evacuation Center & Sitio Scope -->
                        <div class="row g-3 mb-3">
                            <div class="col-md-6">
                                <label for="evatrack_center_id" class="form-label fw-semibold text-dark" style="font-size: 13px;">
                                    Evacuation Center Scope <span class="text-danger">*</span>
                                </label>
                                <select class="form-select" id="evatrack_center_id" name="center_id" required>
                                    <option value="all" selected>All Evacuation Centers (all)</option>
                                    @foreach(($evatrackOptions['centers'] ?? []) as $center)
                                        <option value="{{ $center['evacuation_center_id'] }}">
                                            {{ $center['name'] }} ({{ $center['status'] ?? 'active' }})
                                        </option>
                                    @endforeach
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label for="evatrack_sitio_id" class="form-label fw-semibold text-dark" style="font-size: 13px;">
                                    Location Scope (Sitio) <span class="text-danger">*</span>
                                </label>
                                <select class="form-select" id="evatrack_sitio_id" name="sitio_id" required>
                                    <option value="all" selected>All Sitios (all)</option>
                                    @foreach(($evatrackOptions['sitios'] ?? []) as $sitio)
                                        <option value="{{ $sitio['sitio_id'] }}">
                                            {{ $sitio['sitio_name'] ?? ('Sitio #' . $sitio['sitio_id']) }}
                                        </option>
                                    @endforeach
                                </select>
                            </div>
                        </div>

                        <!-- Included Findings / Report Sections -->
                        <div class="mb-3">
                            <label class="form-label fw-semibold text-dark mb-1" style="font-size: 13px;">
                                Included Findings <span class="text-danger">*</span>
                            </label>
                            <p class="text-muted mb-2" style="font-size: 12px;">
                                Select 1 to {{ count($validSections) }} report sections to include.
                            </p>
                            <div class="row g-2">
                                @foreach($validSections as $key => $meta)
                                    <div class="col-md-6">
                                        <div class="form-check p-2 border rounded-2 bg-light-subtle">
                                            <input class="form-check-input ms-0 me-2 evatrack-section-checkbox" type="checkbox" name="included_sections[]" value="{{ $key }}" id="evatrack_section_{{ $key }}" checked>
                                            <label class="form-check-label fw-medium text-dark" for="evatrack_section_{{ $key }}" style="font-size: 12px;">
                                                <span class="badge bg-secondary me-1">{{ $meta['numeral'] }}</span> {{ $meta['label'] }}
                                            </label>
                                        </div>
                                    </div>
                                @endforeach
                            </div>
                        </div>

                        <!-- Report Format & Reference -->
                        <div class="row g-3 mb-0">
                            <div class="col-md-6">
                                <label for="evatrack_format" class="form-label fw-semibold text-dark" style="font-size: 13px;">
                                    File Format <span class="text-danger">*</span>
                                </label>
                                <select class="form-select" id="evatrack_format" name="format" required>
                                    <option value="pdf" selected>PDF Document (.pdf)</option>
                                    <option value="csv">CSV Data Table (.csv)</option>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label for="evatrack_reference" class="form-label fw-semibold text-dark" style="font-size: 13px;">
                                    Partner Reference <span class="text-muted fw-normal">(Optional)</span>
                                </label>
                                <input type="text" class="form-control" id="evatrack_reference" name="reference" placeholder="e.g. ST-2026-001" maxlength="120">
                            </div>
                        </div>
                    @else
                        <div class="alert alert-warning d-flex align-items-start gap-2 mb-3" style="border-radius: 6px;">
                            <i class="fas fa-triangle-exclamation mt-1"></i>
                            <div style="font-size: 13px;">
                                <div class="fw-semibold">EvaTrack Options Unavailable</div>
                                <div class="text-muted">
                                    {{ $evatrackError ?? 'Could not retrieve disaster events and evacuation centers from EvaTrack API.' }}
                                </div>
                                <div class="mt-2 text-muted">
                                    Make sure EvaTrack is running on <code style="font-size: 12px;">{{ config('services.evatrack.base_url') }}</code> and the API key is configured.
                                </div>
                            </div>
                        </div>

                        <div class="row g-3">
                            <div class="col-md-6">
                                <label for="fallback_evatrack_event_id" class="form-label fw-semibold text-dark" style="font-size: 13px;">
                                    Event ID <span class="text-muted fw-normal">(leave blank for all)</span>
                                </label>
                                <input type="text" class="form-control" id="fallback_evatrack_event_id" name="event_id" placeholder="e.g. EVT-20261213-PP4G2E">
                            </div>
                            <div class="col-md-6">
                                <label for="fallback_evatrack_format" class="form-label fw-semibold text-dark" style="font-size: 13px;">
                                    File Format
                                </label>
                                <select class="form-select" id="fallback_evatrack_format" name="format">
                                    <option value="pdf" selected>PDF Document (.pdf)</option>
                                    <option value="csv">CSV Data Table (.csv)</option>
                                </select>
                            </div>
                        </div>
                    @endif
                </div>

                <div class="modal-footer border-top bg-light">
                    <button type="button" class="btn btn-outline-secondary btn-sm" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary btn-sm" id="evatrackSubmitBtn">
                        <i class="fas fa-file-arrow-down me-1"></i> Generate Report
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', function () {
    const eventSelect = document.getElementById('evatrack_event_id');
    const eventNameInput = document.getElementById('evatrack_event_name');
    const submitBtn = document.getElementById('evatrackSubmitBtn');
    const checkboxes = document.querySelectorAll('.evatrack-section-checkbox');

    function syncEventName() {
        if (!eventSelect || !eventNameInput) return;
        const opt = eventSelect.options[eventSelect.selectedIndex];
        eventNameInput.value = opt ? (opt.getAttribute('data-name') || '') : '';
    }

    function syncSubmitDisabled() {
        if (!submitBtn || checkboxes.length === 0) return;
        const anyChecked = Array.from(checkboxes).some(cb => cb.checked);
        submitBtn.disabled = !anyChecked;
    }

    if (eventSelect) {
        eventSelect.addEventListener('change', syncEventName);
        syncEventName();
    }

    checkboxes.forEach(cb => cb.addEventListener('change', syncSubmitDisabled));
    syncSubmitDisabled();
});
</script>
@endsection
