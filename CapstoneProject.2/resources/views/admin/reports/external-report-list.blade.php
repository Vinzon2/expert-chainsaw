<div class="card border-0 shadow-sm" style="border-radius: 8px; background: #ffffff;">
    <div class="card-header bg-transparent border-bottom pt-3 px-3 pb-3 d-flex justify-content-between align-items-center flex-wrap gap-2">
        <h6 class="fw-bold mb-0" style="color: #172b4d;">
            <i class="fas fa-list text-primary me-2"></i> {{ $title }} ({{ $reports instanceof \Illuminate\Contracts\Pagination\LengthAwarePaginator ? $reports->total() : $reports->count() }})
        </h6>
        @if($showPdfDownload ?? true)
            <a href="{{ route($pdfRoute, request()->query()) }}" class="btn btn-outline-primary btn-sm">
                <i class="fas fa-file-pdf me-1"></i> Download PDF
            </a>
        @endif
    </div>
    <div class="card-body p-3">
        @forelse($reports as $report)
            <article class="border rounded p-3 mb-3">
                <h6 class="fw-bold mb-3">Report {{ ($reports instanceof \Illuminate\Contracts\Pagination\LengthAwarePaginator ? ($reports->firstItem() ?? 1) + $loop->index : $loop->iteration) }}</h6>
                <dl class="row mb-0">
                    @foreach($report as $field => $value)
                        <dt class="col-sm-4 col-lg-3 mb-2">{{ \Illuminate\Support\Str::headline((string) $field) }}</dt>
                        <dd class="col-sm-8 col-lg-9 mb-2 text-break">
                            @if(is_array($value) || is_object($value))
                                <pre class="mb-0 text-break">{{ json_encode($value, JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE) }}</pre>
                            @elseif(is_bool($value))
                                {{ $value ? 'Yes' : 'No' }}
                            @else
                                {{ $value ?? '—' }}
                            @endif
                        </dd>
                    @endforeach
                </dl>
            </article>
        @empty
            <div class="text-center py-4 text-muted">
                <i class="fas fa-inbox fa-3x mb-3 text-secondary d-block"></i>
                <h6 class="fw-bold text-dark">No reports found</h6>
                <p class="mb-0" style="font-size: 13px;">No external report records are available for the selected filters.</p>
            </div>
        @endforelse
    </div>
    @if($reports instanceof \Illuminate\Contracts\Pagination\LengthAwarePaginator && $reports->hasPages())
        <div class="card-footer d-flex flex-column flex-md-row justify-content-between align-items-center gap-2 bg-transparent border-top py-3 px-3">
            <div class="text-muted" style="font-size: 13px;">
                Showing <span class="fw-semibold">{{ $reports->firstItem() ?? 0 }}</span> to <span class="fw-semibold">{{ $reports->lastItem() ?? 0 }}</span> of <span class="fw-semibold">{{ $reports->total() }}</span> records (Page {{ $reports->currentPage() }} of {{ $reports->lastPage() }})
            </div>
            <div>
                {{ $reports->withQueryString()->links('pagination::bootstrap-5') }}
            </div>
        </div>
    @elseif($reports instanceof \Illuminate\Contracts\Pagination\LengthAwarePaginator && $reports->total() > 0)
        <div class="card-footer bg-transparent border-top py-2 px-3 text-muted" style="font-size: 13px;">
            Showing all <span class="fw-semibold">{{ $reports->total() }}</span> {{ \Illuminate\Support\Str::plural('record', $reports->total()) }}
        </div>
    @endif
</div>
