@extends('layouts.admin')

@section('page_title', 'Rescue Operations — ResQperations')
@section('page_icon')
    <i class="fas fa-life-ring"></i>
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
            <h4 class="mb-0 fw-bold" style="color: #091e42;">Rescue Operations — ResQperations</h4>
            <p class="text-muted mb-0" style="font-size: 13px;">
                Rescue missions, responder updates, and official BDRRMC situation reports.
            </p>
        </div>
        <div class="d-flex align-items-center gap-2">
            <button type="button" class="btn btn-primary btn-sm" data-bs-toggle="modal" data-bs-target="#requestRescueReportModal" style="border-radius: 6px;">
                <i class="fas fa-file-circle-plus me-1"></i> Request Report
            </button>
            <a href="{{ route('admin.reports.index') }}" class="btn btn-outline-secondary btn-sm" style="border-radius: 6px;">
                <i class="fas fa-arrow-left me-1"></i> Back to Reports
            </a>
        </div>
    </div>

    @if($resqperationError)
        <div class="alert alert-light border d-flex align-items-start gap-2 mb-4" style="border-radius: 8px; background: #fffcf5;">
            <i class="fas fa-circle-exclamation text-warning mt-1"></i>
            <div style="font-size: 13px;">
                <span class="fw-semibold text-dark">ResQperation Reports Connection Note:</span>
                <span class="text-muted">{{ $resqperationError }} Configure the host origin and key in <code style="font-size: 12px;">.env</code> (currently: <code style="font-size: 12px;">{{ config('services.resqperations.base_url') }}</code>).</span>
            </div>
        </div>
    @endif

    @include('admin.reports.generated-report-list', ['reportType' => 'rescue'])
</div>

<!-- Modal: Request Report from ResQperation -->
<div class="modal fade" id="requestRescueReportModal" tabindex="-1" aria-labelledby="requestRescueReportModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content border-0 shadow">
            <div class="modal-header border-bottom pb-3" style="background: #f8fafc;">
                <div>
                    <h5 class="modal-title fw-bold text-dark" id="requestRescueReportModalLabel">
                        <i class="fas fa-file-circle-plus text-primary me-2"></i>Request BDRRMC Situation Report
                    </h5>
                    <p class="text-muted mb-0" style="font-size: 13px;">
                        Select a disaster event, sitio scope, and sections to generate an official ResQperation report.
                    </p>
                </div>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>

            <form method="POST" action="{{ route('admin.reports.rescue-request') }}">
                @csrf
                <div class="modal-body p-4">
                    @if(!empty($resqperationOptions) && !empty($resqperationOptions['events']))
                        <!-- Disaster Event Selection -->
                        <div class="mb-3">
                            <label for="event_id" class="form-label fw-semibold text-dark" style="font-size: 13px;">
                                Disaster Event <span class="text-danger">*</span>
                            </label>
                            <select class="form-select" id="event_id" name="event_id" required>
                                <option value="" disabled selected>— Select a disaster event —</option>
                                @foreach($resqperationOptions['events'] as $event)
                                    <option value="{{ $event['event_id'] }}" data-name="{{ $event['name'] ?? $event['label'] ?? $event['event_id'] }}">
                                        {{ $event['name'] ?? $event['label'] ?? $event['event_id'] }} ({{ $event['status'] ?? 'Active' }})
                                    </option>
                                @endforeach
                            </select>
                            <input type="hidden" name="event_name" id="event_name" value="">
                            <div class="form-text" style="font-size: 11px;">
                                Loaded dynamically from ResQperation (<code style="font-size: 11px;">/external/reports/options</code>).
                            </div>
                        </div>

                        <!-- Sitio Scope Selection -->
                        <div class="mb-3">
                            <label for="sitio_id" class="form-label fw-semibold text-dark" style="font-size: 13px;">
                                Location Scope (Sitio) <span class="text-danger">*</span>
                            </label>
                            <select class="form-select" id="sitio_id" name="sitio_id" required>
                                <option value="all" data-name="All Sitios" selected>All Sitios (all)</option>
                                @foreach(($resqperationOptions['sitios'] ?? []) as $sitio)
                                    <option value="{{ $sitio['sitio_id'] }}" data-name="{{ $sitio['sitio_name'] ?? ('Sitio #' . $sitio['sitio_id']) }}">
                                        {{ $sitio['sitio_name'] ?? ('Sitio #' . $sitio['sitio_id']) }}
                                    </option>
                                @endforeach
                            </select>
                            <input type="hidden" name="sitio_name" id="sitio_name" value="All Sitios">
                            <div class="form-text" style="font-size: 11px;">
                                Choose "All Sitios" for full barangay scope, or select a specific registered sitio.
                            </div>
                        </div>

                        <!-- Included Findings / Report Sections -->
                        <div class="mb-3">
                            <label class="form-label fw-semibold text-dark mb-1" style="font-size: 13px;">
                                Included Findings <span class="text-danger">*</span>
                            </label>
                            <p class="text-muted mb-2" style="font-size: 12px;">
                                Select 1 to 6 report sections to include.
                            </p>
                            <div class="row g-2">
                                @foreach($validSections as $key => $label)
                                    <div class="col-md-6">
                                        <div class="form-check p-2 border rounded-2 bg-light-subtle">
                                            <input class="form-check-input ms-0 me-2" type="checkbox" name="included_sections[]" value="{{ $key }}" id="section_{{ $key }}" checked>
                                            <label class="form-check-label fw-medium text-dark" for="section_{{ $key }}" style="font-size: 12px;">
                                                <span class="badge bg-secondary me-1">{{ $key }}</span> {{ $label }}
                                            </label>
                                        </div>
                                    </div>
                                @endforeach
                            </div>
                        </div>

                        <!-- Report Format & Reference -->
                        <div class="row g-3 mb-3">
                            <div class="col-md-6">
                                <label for="format" class="form-label fw-semibold text-dark" style="font-size: 13px;">
                                    File Format <span class="text-danger">*</span>
                                </label>
                                <select class="form-select" id="format" name="format" required>
                                    <option value="pdf" selected>PDF Document (.pdf)</option>
                                    <option value="xlsx">Excel Workbook (.xlsx)</option>
                                    <option value="csv">CSV Data Table (.csv)</option>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label for="reference" class="form-label fw-semibold text-dark" style="font-size: 13px;">
                                    Partner Reference <span class="text-muted fw-normal">(Optional)</span>
                                </label>
                                <input type="text" class="form-control" id="reference" name="reference" placeholder="e.g. ST-2026-001" maxlength="120">
                            </div>
                        </div>

                        <!-- Purpose -->
                        <div class="mb-0">
                            <label for="purpose" class="form-label fw-semibold text-dark" style="font-size: 13px;">
                                Purpose <span class="text-muted fw-normal">(Optional)</span>
                            </label>
                            <textarea class="form-control" id="purpose" name="purpose" rows="2" maxlength="2000">Post-disaster assessment and coordination of rescue operations and relief assistance.</textarea>
                        </div>
                    @else
                        <div class="alert alert-warning d-flex align-items-start gap-2 mb-3" style="border-radius: 6px;">
                            <i class="fas fa-triangle-exclamation mt-1"></i>
                            <div style="font-size: 13px;">
                                <div class="fw-semibold">ResQperation Options Unavailable</div>
                                <div class="text-muted">
                                    {{ $resqperationError ?? 'Could not retrieve disaster events and sitios from ResQperation API.' }}
                                </div>
                                <div class="mt-2 text-muted">
                                    Make sure ResQperation is running on <code style="font-size: 12px;">{{ config('services.resqperations.base_url') }}</code> and the API key is configured.
                                </div>
                            </div>
                        </div>

                        <div class="row g-3">
                            <div class="col-md-6">
                                <label for="fallback_event_id" class="form-label fw-semibold text-dark" style="font-size: 13px;">
                                    Event ID <span class="text-muted fw-normal">(leave blank for latest)</span>
                                </label>
                                <input type="text" class="form-control" id="fallback_event_id" name="event_id" placeholder="e.g. EVT-20261108-9791">
                            </div>
                            <div class="col-md-6">
                                <label for="fallback_format" class="form-label fw-semibold text-dark" style="font-size: 13px;">
                                    File Format
                                </label>
                                <select class="form-select" id="fallback_format" name="format">
                                    <option value="pdf" selected>PDF Document (.pdf)</option>
                                    <option value="xlsx">Excel Workbook (.xlsx)</option>
                                    <option value="csv">CSV Data Table (.csv)</option>
                                </select>
                            </div>
                        </div>
                    @endif
                </div>

                <div class="modal-footer border-top bg-light">
                    <button type="button" class="btn btn-outline-secondary btn-sm" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary btn-sm" id="submitReportBtn">
                        <i class="fas fa-paper-plane me-1"></i> Generate Report
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', function () {
    const eventSelect = document.getElementById('event_id');
    const eventNameInput = document.getElementById('event_name');
    const sitioSelect = document.getElementById('sitio_id');
    const sitioNameInput = document.getElementById('sitio_name');

    if (eventSelect && eventNameInput) {
        eventSelect.addEventListener('change', function () {
            const selectedOpt = eventSelect.options[eventSelect.selectedIndex];
            if (selectedOpt) {
                eventNameInput.value = selectedOpt.getAttribute('data-name') || selectedOpt.text;
            }
        });
    }

    if (sitioSelect && sitioNameInput) {
        sitioSelect.addEventListener('change', function () {
            const selectedOpt = sitioSelect.options[sitioSelect.selectedIndex];
            if (selectedOpt) {
                sitioNameInput.value = selectedOpt.getAttribute('data-name') || selectedOpt.text;
            }
        });
    }
});
</script>
@endsection
