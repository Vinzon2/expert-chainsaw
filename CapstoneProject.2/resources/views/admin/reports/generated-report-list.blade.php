<div class="card border-0 shadow-sm mb-4" style="border-radius: 8px; background: #ffffff;">
    <div class="card-header bg-transparent border-bottom pt-3 px-3 pb-3">
        <h6 class="fw-bold mb-0" style="color: #172b4d;">
            <i class="fas fa-file-pdf text-primary me-2"></i>Generated Reports
        </h6>
    </div>
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0">
            <thead class="table-light">
                <tr>
                    <th scope="col" class="px-3">Report Type</th>
                    <th scope="col">Format</th>
                    <th scope="col">Status</th>
                    <th scope="col">Requested</th>
                    <th scope="col" class="text-end px-3">File</th>
                </tr>
            </thead>
            <tbody>
                @forelse($generatedReports as $generatedReport)
                    @php
                        $downloadHref = !empty($generatedReport['attachment_url'])
                            ? $generatedReport['attachment_url']
                            : (!empty($generatedReport['download_url'])
                                ? $generatedReport['download_url']
                                : route('admin.reports.generated-download', ['type' => $reportType, 'id' => $generatedReport['id']]));
                        $previewHref = !empty($generatedReport['download_url'])
                            ? $generatedReport['download_url']
                            : route('admin.reports.generated-download', ['type' => $reportType, 'id' => $generatedReport['id'], 'inline' => 1]);
                    @endphp
                    <tr>
                        <td class="px-3 fw-semibold">{{ $generatedReport['report_type'] }}</td>
                        <td>{{ $generatedReport['format'] }}</td>
                        <td><span class="badge bg-success-subtle text-success-emphasis">Ready</span></td>
                        <td>{{ $generatedReport['created_at'] ?? '—' }}</td>
                        <td class="text-end px-3">
                            <div class="d-inline-flex align-items-center gap-1">
                                @if(strtoupper($generatedReport['format'] ?? 'PDF') === 'PDF')
                                    <button type="button"
                                        class="btn btn-outline-secondary btn-sm btn-view-generated-report"
                                        style="border-radius: 6px;"
                                        data-bs-toggle="modal"
                                        data-bs-target="#viewGeneratedReportModal"
                                        data-report-title="{{ $generatedReport['report_type'] }}"
                                        data-preview-url="{{ $previewHref }}"
                                        data-download-url="{{ $downloadHref }}">
                                        <i class="fas fa-eye me-1"></i> View Report
                                    </button>
                                @endif
                                <a href="{{ $downloadHref }}" @if(!empty($generatedReport['download_url'])) target="_blank" rel="noopener noreferrer" @endif
                                    class="btn btn-outline-primary btn-sm" style="border-radius: 6px;">
                                    <i class="fas fa-download me-1"></i> Download
                                </a>
                            </div>
                        </td>
                    </tr>
                @empty
                    <tr>
                        <td colspan="5" class="text-center text-muted py-4">No reports have been requested yet.</td>
                    </tr>
                @endforelse
            </tbody>
        </table>
    </div>
</div>

<!-- Modal: View Generated Report Preview -->
<div class="modal fade" id="viewGeneratedReportModal" tabindex="-1" aria-labelledby="viewGeneratedReportModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-xl modal-dialog-centered">
        <div class="modal-content border-0 shadow">
            <div class="modal-header border-bottom py-2 px-3" style="background: #f8fafc;">
                <h6 class="modal-title fw-bold text-dark mb-0" id="viewGeneratedReportModalLabel">
                    <i class="fas fa-file-pdf text-primary me-2"></i><span id="previewReportTitle">Report Preview</span>
                </h6>
                <div class="d-flex align-items-center gap-2">
                    <a href="#" id="previewReportDownloadBtn" target="_blank" rel="noopener noreferrer" class="btn btn-primary btn-sm" style="border-radius: 6px;">
                        <i class="fas fa-download me-1"></i> Download
                    </a>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
            </div>
            <div class="modal-body p-0" style="height: 75vh; background: #f1f5f9;">
                <iframe id="previewReportIframe" src="about:blank" title="Report Preview" style="width: 100%; height: 100%; border: 0;"></iframe>
            </div>
        </div>
    </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', function () {
    const modalEl = document.getElementById('viewGeneratedReportModal');
    const iframeEl = document.getElementById('previewReportIframe');
    const titleEl = document.getElementById('previewReportTitle');
    const downloadBtn = document.getElementById('previewReportDownloadBtn');

    document.querySelectorAll('.btn-view-generated-report').forEach(function (btn) {
        btn.addEventListener('click', function () {
            if (titleEl) titleEl.textContent = this.getAttribute('data-report-title') || 'Report Preview';
            if (iframeEl) iframeEl.src = this.getAttribute('data-preview-url') || 'about:blank';
            if (downloadBtn) downloadBtn.href = this.getAttribute('data-download-url') || '#';
        });
    });

    if (modalEl && iframeEl) {
        modalEl.addEventListener('hidden.bs.modal', function () {
            iframeEl.src = 'about:blank';
        });
    }
});
</script>
