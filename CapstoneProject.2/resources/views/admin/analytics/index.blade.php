@extends('layouts.admin')

@section('page_title', 'Analytics')
@section('page_icon')
    <i class="fas fa-chart-bar"></i>
@endsection

@push('styles')
<style>
    .analytics-filter-card {
        background: #ffffff;
        border-radius: 12px;
        border: 1px solid #e2e8f0;
        box-shadow: 0 2px 10px rgba(15, 23, 42, 0.05);
        padding: 18px 24px;
        margin-bottom: 24px;
    }
    .analytics-stat-card {
        background: #ffffff;
        border-radius: 12px;
        border: 1px solid #e2e8f0;
        box-shadow: 0 2px 10px rgba(15, 23, 42, 0.05);
        padding: 20px;
        height: 100%;
        display: flex;
        flex-direction: column;
        justify-content: space-between;
        transition: transform 0.15s ease, box-shadow 0.15s ease;
    }
    .analytics-stat-card:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 16px rgba(15, 23, 42, 0.08);
    }
    .analytics-stat-label {
        font-size: 12px;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        color: #5e6c84;
        margin-bottom: 8px;
        display: flex;
        align-items: center;
        gap: 8px;
    }
    .analytics-stat-value {
        font-size: 28px;
        font-weight: 700;
        color: #172b4d;
        line-height: 1.1;
    }
    .analytics-stat-subtext {
        font-size: 12px;
        color: #6b778c;
        margin-top: 6px;
    }
    .analytics-table-card {
        background: #ffffff;
        border-radius: 12px;
        border: 1px solid #e2e8f0;
        box-shadow: 0 2px 10px rgba(15, 23, 42, 0.05);
        overflow: hidden;
        margin-bottom: 24px;
    }
    .analytics-table-header {
        background: #f8fafc;
        border-bottom: 1px solid #ebecf0;
        padding: 14px 20px;
        font-weight: 600;
        color: #172b4d;
        font-size: 14px;
        display: flex;
        align-items: center;
        justify-content: space-between;
    }
    .analytics-table th {
        font-size: 12px;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        color: #5e6c84;
        font-weight: 600;
        background: #f4f6f8;
        padding: 10px 16px;
        border-bottom: 1px solid #e2e8f0;
    }
    .analytics-table td {
        padding: 12px 16px;
        font-size: 13px;
        color: #172b4d;
        vertical-align: middle;
        border-bottom: 1px solid #ebecf0;
    }
    .analytics-badge-scope {
        background-color: #deebff;
        color: #1a3a5c;
        font-weight: 600;
        padding: 4px 10px;
        border-radius: 6px;
        font-size: 12px;
        display: inline-flex;
        align-items: center;
        gap: 6px;
    }
    .analytics-combobox {
        position: relative;
        min-width: 0;
    }
    .analytics-combobox-menu {
        position: absolute;
        z-index: 1050;
        top: calc(100% + 4px);
        left: 0;
        right: 0;
        max-height: 240px;
        overflow-y: auto;
        padding: 4px;
        background: #ffffff;
        border: 1px solid #dfe1e6;
        border-radius: 8px;
        box-shadow: 0 6px 18px rgba(15, 23, 42, 0.14);
    }
    .analytics-combobox-option {
        display: block;
        width: 100%;
        padding: 8px 10px;
        border: 0;
        border-radius: 5px;
        background: transparent;
        color: #172b4d;
        font-size: 13px;
        text-align: left;
    }
    .analytics-combobox-option:hover,
    .analytics-combobox-option:focus {
        background: #f1f5f9;
        outline: none;
    }
</style>
@endpush

@section('content')

<!-- Barangay and sitio search filters -->
<div class="analytics-filter-card">
    <div class="row align-items-center g-3">
        <div class="col-lg-5 col-md-12">
            <div class="d-flex align-items-center gap-2 mb-1">
                <span class="analytics-badge-scope">
                    <i class="fas fa-map-marker-alt"></i> Barangay
                </span>
                <span class="text-muted" style="font-size: 12px;">Current area</span>
            </div>
            <h5 style="margin: 0; font-weight: 700; color: #172b4d;">
                {{ $selectedBarangay ? $selectedBarangay->barangay_name : 'Barangay Mambaling' }}
                <small class="text-muted" style="font-size: 13px; font-weight: 500;">
                    ({{ $selectedBarangay?->city?->city_name ?? 'Cebu City' }})
                </small>
            </h5>
        </div>

        <div class="col-lg-7 col-md-12">
            <form action="{{ route('admin.analytics.index') }}" method="GET" id="analyticsFilterForm" class="d-flex flex-wrap gap-2 justify-content-lg-end align-items-center">
                <input type="hidden" name="barangay_id" id="barangayIdInput" value="{{ $selectedBarangayId }}">

                <div class="input-group analytics-combobox" style="max-width: 260px;">
                    <span class="input-group-text bg-light border-end-0" style="border-color: #dfe1e6; color: #6b778c;">
                        <i class="fas fa-search"></i>
                    </span>
                    <input type="text"
                           id="sitioSearchInput"
                           name="sitio_search"
                           class="form-control border-start-0"
                           style="border-color: #dfe1e6; font-size: 13px;"
                           aria-label="Search Sitio"
                           aria-haspopup="listbox"
                           aria-expanded="false"
                           aria-controls="sitioOptions"
                           placeholder="Search Sitio"
                           autocomplete="off"
                           value="{{ $sitioSearch }}">
                    <button type="button" class="btn btn-outline-secondary" data-dropdown-toggle="sitioOptions" aria-label="Show sitios">
                        <i class="fas fa-chevron-down"></i>
                    </button>
                    <div id="sitioOptions" class="analytics-combobox-menu" role="listbox" hidden>
                        @foreach($availableSitios as $sitio)
                            <button type="button" class="analytics-combobox-option" role="option" data-label="{{ $sitio->sitio_name }}">
                                {{ $sitio->sitio_name }}
                            </button>
                        @endforeach
                    </div>
                </div>

                <button type="submit" class="btn btn-primary btn-sm px-3" style="background-color: #1a3a5c; border-color: #1a3a5c;">
                    <i class="fas fa-filter me-1"></i> Filter
                </button>
                @if($sitioSearch)
                    <a href="{{ route('admin.analytics.index') }}" class="btn btn-outline-secondary btn-sm px-3">
                        <i class="fas fa-times me-1"></i> Clear
                    </a>
                @endif
            </form>
        </div>
    </div>
</div>

@push('scripts')
<script>
    (() => {
        const sitioInput = document.getElementById('sitioSearchInput');

        const setupDropdown = (input, menu, onSelect) => {
            if (!input || !menu) return;
            const options = Array.from(menu.querySelectorAll('.analytics-combobox-option'));
            const close = () => {
                menu.hidden = true;
                input.setAttribute('aria-expanded', 'false');
            };
            const open = () => {
                menu.hidden = false;
                input.setAttribute('aria-expanded', 'true');
                options.forEach((option) => {
                    option.hidden = false;
                });
            };
            const filter = () => {
                const query = input.value.trim().toLocaleLowerCase();
                options.forEach((option) => {
                    option.hidden = query !== '' && !option.dataset.label.toLocaleLowerCase().includes(query);
                });
            };

            input.addEventListener('focus', open);
            input.addEventListener('input', () => {
                open();
                filter();
                onSelect?.input?.();
            });

            menu.closest('.analytics-combobox')?.querySelector('[data-dropdown-toggle]')?.addEventListener('click', () => {
                menu.hidden ? open() : close();
                input.focus();
            });

            options.forEach((option) => {
                option.addEventListener('click', () => {
                    input.value = option.dataset.label;
                    close();
                    onSelect(option);
                });
            });

            document.addEventListener('click', (event) => {
                if (!menu.closest('.analytics-combobox')?.contains(event.target)) close();
            });
        };

        setupDropdown(sitioInput, document.getElementById('sitioOptions'), () => {});
    })();
</script>
@endpush

<!-- Primary Statistics Grid -->
<div class="row g-3 mb-4">
    <!-- Total Households -->
    <div class="col-md-4">
        <div class="analytics-stat-card" style="border-left: 4px solid #1a3a5c;">
            <div>
                <div class="analytics-stat-label">
                    <i class="fas fa-home text-primary"></i> Households
                </div>
                <div class="analytics-stat-value">{{ number_format($totalHouseholds) }}</div>
            </div>
            <div class="analytics-stat-subtext">
                In {{ $selectedBarangay ? $selectedBarangay->barangay_name : 'Mambaling' }}
            </div>
        </div>
    </div>

    <!-- Total Population -->
    <div class="col-md-4">
        <div class="analytics-stat-card" style="border-left: 4px solid #159962;">
            <div>
                <div class="analytics-stat-label">
                    <i class="fas fa-users text-success"></i> Residents
                </div>
                <div class="analytics-stat-value">{{ number_format($totalMembers) }}</div>
            </div>
            <div class="analytics-stat-subtext">
                In this barangay
            </div>
        </div>
    </div>

    <!-- Total Vulnerable Individuals -->
    <div class="col-md-4">
        <div class="analytics-stat-card" style="border-left: 4px solid #ff991f;">
            <div>
                <div class="analytics-stat-label">
                    <i class="fas fa-shield-alt text-warning"></i> Vulnerable residents
                </div>
                <div class="analytics-stat-value text-warning">
                    {{ number_format($vulnerableMembersCount) }}
                </div>
            </div>
            <div class="analytics-stat-subtext">
                Children, seniors, PWDs & pregnant
            </div>
        </div>
    </div>
</div>

<!-- Detailed Vulnerability Breakdown Cards -->
<div class="row g-3 mb-4">
    @foreach($vulnerabilityBreakdown as $group)
        <div class="col-xl-3 col-md-6">
            <div class="analytics-stat-card">
                <div class="analytics-stat-label"><i class="{{ $group['icon'] }}"></i> {{ $group['label'] }}</div>
                <div class="analytics-stat-value">{{ number_format($group['count']) }}</div>
                <div class="analytics-stat-subtext">
                    {{ number_format($group['percentage'], 1) }}% of residents
                </div>
            </div>
        </div>
    @endforeach
</div>

<!-- Sitio Vulnerability Rankings (Requirement 5: Ratio as %) -->
<div class="analytics-table-card">
    <div class="analytics-table-header">
        <div>
            <i class="fas fa-map-marked-alt text-primary me-2"></i>
            <strong>Vulnerability by sitio</strong>
            <span class="text-muted ms-2" style="font-size: 13px; font-weight: normal;">
                ({{ $selectedBarangay ? $selectedBarangay->barangay_name : 'Mambaling' }})
            </span>
        </div>
        <span class="badge analytics-sitio-count" style="background-color: #ebecf0; color: #42526e;">
            {{ $sitioDistribution->count() }} sitios
        </span>
    </div>

    <div class="table-responsive">
        <table class="table analytics-table mb-0">
            <thead>
                <tr>
                    <th style="width: 70px; text-align: center;">Rank</th>
                    <th>Sitio / Purok</th>
                    <th style="text-align: right;">Residents</th>
                    <th style="text-align: right;">Vulnerable residents</th>
                    <th style="width: 280px;">Vulnerability Percentage</th>
                </tr>
            </thead>
            <tbody>
                @forelse($sitioDistribution as $index => $sitio)
                    <tr>
                        <td style="text-align: center; font-weight: 700; color: #5e6c84;">
                            #{{ $index + 1 }}
                        </td>
                        <td>
                            <strong style="color: #172b4d;">{{ $sitio->sitio_name }}</strong>
                            <small class="text-muted d-block">{{ $sitio->household_count }} households</small>
                        </td>
                        <td style="text-align: right; font-weight: 600;">
                            {{ number_format($sitio->population) }}
                        </td>
                        <td style="text-align: right; font-weight: 700; color: #de350b;">
                            {{ number_format($sitio->vulnerable_count) }}
                        </td>
                        <td>
                            <div class="d-flex align-items-center gap-2">
                                <div class="progress flex-grow-1" style="height: 12px; border-radius: 6px; background-color: #ebecf0;">
                                    <div class="progress-bar"
                                         role="progressbar"
                                         style="width: {{ min(100, $sitio->vulnerability_ratio_percent) }}%; background: linear-gradient(90deg, #ff7452 0%, #de350b 100%); border-radius: 6px;"
                                         aria-valuenow="{{ $sitio->vulnerability_ratio_percent }}"
                                         aria-valuemin="0"
                                         aria-valuemax="100">
                                    </div>
                                </div>
                                <span style="font-weight: 700; font-size: 13px; color: #172b4d; min-width: 55px; text-align: right;">
                                    {{ number_format($sitio->vulnerability_ratio_percent, 1) }}%
                                </span>
                            </div>
                        </td>
                    </tr>
                @empty
                    <tr>
                        <td colspan="5" class="text-center py-4 text-muted">
                            <i class="fas fa-inbox fa-2x mb-2 d-block" style="color: #c1c7d0;"></i>
                            No sitio data for {{ $selectedBarangay ? $selectedBarangay->barangay_name : 'this barangay' }}.
                        </td>
                    </tr>
                @endforelse
            </tbody>
        </table>
    </div>
</div>

<!-- Demographics Breakdown (Age & Gender) -->
<div class="row g-3">
    <!-- Age Distribution -->
    <div class="col-lg-6">
        <div class="analytics-table-card">
            <div class="analytics-table-header">
                <div><i class="fas fa-chart-pie text-primary me-2"></i> Age Distribution</div>
            </div>
            <div class="p-3">
                <div id="ageDistributionChartWrapper" style="position: relative; height: 260px; width: 100%;">
                    <canvas id="ageDistributionPieChart"></canvas>
                </div>
                <div id="ageDistributionEmptyState" class="flex-column justify-content-center align-items-center py-5 text-muted" style="display: none; height: 260px;">
                    <i class="fas fa-chart-pie text-secondary fs-2 mb-2 opacity-50"></i>
                    <span style="font-size: 13px;">No age demographic records available</span>
                </div>
            </div>
        </div>
    </div>

    <!-- Gender Distribution -->
    <div class="col-lg-6">
        <div class="analytics-table-card">
            <div class="analytics-table-header">
                <div><i class="fas fa-venus-mars text-primary me-2"></i> Gender Distribution</div>
            </div>
            <div class="table-responsive">
                <table class="table analytics-table mb-0">
                    <thead>
                        <tr>
                            <th>Gender</th>
                            <th style="text-align: right;">Count</th>
                            <th style="text-align: right;">Percentage</th>
                        </tr>
                    </thead>
                    <tbody>
                        @php $totalGender = $genderDistribution->sum('count'); @endphp
                        @forelse($genderDistribution as $g)
                            <tr>
                                <td>
                                    <i class="fas fa-{{ strtolower($g['type']) === 'male' ? 'mars text-primary' : 'venus text-danger' }} me-2"></i>
                                    {{ $g['type'] }}
                                </td>
                                <td style="text-align: right; font-weight: 600;">{{ number_format($g['count']) }}</td>
                                <td style="text-align: right; color: #6b778c;">
                                    {{ $totalGender > 0 ? number_format(($g['count'] / $totalGender) * 100, 1) : 0 }}%
                                </td>
                            </tr>
                        @empty
                            <tr>
                                <td colspan="3" class="text-center py-3 text-muted">No gender demographic records</td>
                            </tr>
                        @endforelse
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

@push('scripts')
<script>
    function initAgeDistributionChart() {
        const canvas = document.getElementById('ageDistributionPieChart');
        if (!canvas) return;

        // Clean up any existing chart instance to prevent canvas reuse collision
        if (window.ageDistributionChartInstance) {
            window.ageDistributionChartInstance.destroy();
            window.ageDistributionChartInstance = null;
        }

        const ageData = @json($ageDistribution);
        const labels = ageData.map(item => item.range + ' yrs');
        const data = ageData.map(item => Number(item.count || 0));
        const total = data.reduce((a, b) => a + b, 0);

        const chartWrapper = document.getElementById('ageDistributionChartWrapper');
        const emptyState = document.getElementById('ageDistributionEmptyState');

        if (total === 0) {
            if (chartWrapper) chartWrapper.style.display = 'none';
            if (emptyState) emptyState.style.display = 'flex';
            return;
        }

        if (emptyState) emptyState.style.display = 'none';
        if (chartWrapper) chartWrapper.style.display = 'block';

        const colors = [
            '#1a3a5c', // Navy
            '#159962', // Dark Green
            '#22d492', // Light Green
            '#ffab00', // Amber
            '#ff5630', // Orange-Red
            '#6554c0', // Purple
            '#00b8d9'  // Cyan
        ];

        const renderChart = () => {
            if (typeof Chart === 'undefined') {
                setTimeout(renderChart, 50);
                return;
            }

            window.ageDistributionChartInstance = new Chart(canvas, {
                type: 'pie',
                data: {
                    labels: labels,
                    datasets: [{
                        data: data,
                        backgroundColor: colors.slice(0, labels.length),
                        borderWidth: 2,
                        borderColor: '#ffffff',
                        hoverOffset: 6
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            position: 'bottom',
                            labels: {
                                boxWidth: 12,
                                padding: 12,
                                font: {
                                    size: 11,
                                    family: "'Inter', sans-serif",
                                    weight: 500
                                },
                                color: '#4a5568'
                            }
                        },
                        tooltip: {
                            callbacks: {
                                label: function (context) {
                                    const val = context.raw || 0;
                                    const pct = total > 0 ? ((val / total) * 100).toFixed(1) : 0;
                                    return ` ${context.label}: ${val.toLocaleString()} (${pct}%)`;
                                }
                            }
                        }
                    }
                }
            });
        };

        renderChart();
    }

    // Initialize immediately if DOM is ready, or on DOMContentLoaded
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', initAgeDistributionChart);
    } else {
        initAgeDistributionChart();
    }
    // Also re-initialize on client-side SPA navigation
    document.addEventListener('spa:page-loaded', initAgeDistributionChart);
</script>
@endpush

@endsection
