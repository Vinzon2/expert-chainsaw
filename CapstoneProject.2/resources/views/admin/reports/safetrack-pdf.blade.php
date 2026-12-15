<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>SafeTrack Barangay Report - {{ $barangay?->barangay_name ?? 'Mambaling' }}</title>
    <style>
        body {
            font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif;
            font-size: 11px;
            color: #172b4d;
            line-height: 1.4;
            margin: 0;
            padding: 20px;
        }
        .header {
            text-align: center;
            border-bottom: 2px solid #1a3a5c;
            padding-bottom: 12px;
            margin-bottom: 20px;
        }
        .header h1 {
            margin: 0;
            font-size: 18px;
            color: #1a3a5c;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        .header h2 {
            margin: 4px 0;
            font-size: 14px;
            color: #091e42;
        }
        .header p {
            margin: 0;
            font-size: 10px;
            color: #6b778c;
        }
        .meta-bar {
            width: 100%;
            margin-bottom: 15px;
            font-size: 10px;
        }
        .meta-bar td {
            padding: 4px 0;
        }
        .metrics-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }
        .metrics-table td {
            width: 25%;
            padding: 10px;
            background: #f4f5f7;
            border: 1px solid #dfe1e6;
            text-align: center;
        }
        .metric-label {
            font-size: 9px;
            font-weight: bold;
            color: #5e6c84;
            text-transform: uppercase;
            margin-bottom: 4px;
        }
        .metric-value {
            font-size: 16px;
            font-weight: bold;
            color: #091e42;
        }
        .section-title {
            font-size: 12px;
            font-weight: bold;
            color: #1a3a5c;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin: 15px 0 8px 0;
            border-left: 3px solid #1a3a5c;
            padding-left: 6px;
        }
        .data-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 15px;
        }
        .data-table th {
            background-color: #f4f5f7;
            color: #172b4d;
            font-weight: bold;
            text-align: left;
            padding: 6px 8px;
            border: 1px solid #dfe1e6;
            font-size: 10px;
        }
        .data-table td {
            padding: 5px 8px;
            border: 1px solid #dfe1e6;
            font-size: 10px;
        }
        .text-center { text-align: center; }
        .text-right { text-align: right; }
        .badge-danger { color: #de350b; font-weight: bold; }
        .badge-warning { color: #ff991f; font-weight: bold; }
        .badge-success { color: #159962; font-weight: bold; }
        .footer {
            margin-top: 30px;
            border-top: 1px solid #dfe1e6;
            padding-top: 10px;
            font-size: 9px;
            color: #7a869a;
        }
        .signoff-table {
            width: 100%;
            margin-top: 30px;
            page-break-inside: avoid;
        }
        .signoff-table td {
            width: 50%;
            padding: 10px;
            vertical-align: top;
        }
        .signoff-line {
            width: 80%;
            border-bottom: 1px solid #091e42;
            margin-top: 40px;
            margin-bottom: 4px;
        }
    </style>
</head>
<body>

    <div class="header">
        <p>REPUBLIC OF THE PHILIPPINES &bull; CITY OF CEBU</p>
        <h1>SafeTrack Community Vulnerability System</h1>
        <h2>Barangay {{ $barangay?->barangay_name ?? 'Mambaling' }} — Official Disaster Risk Profile</h2>
        <p>Generated on {{ $exportDate->format('F d, Y \a\t h:i A') }}</p>
    </div>

    <table class="meta-bar">
        <tr>
            <td><strong>Barangay:</strong> {{ $barangay?->barangay_name ?? 'Mambaling' }} (ID: {{ $barangayId }})</td>
            <td class="text-right"><strong>City / Province:</strong> {{ $barangay?->city?->city_name ?? 'Cebu City' }}, Cebu</td>
        </tr>
    </table>

    <!-- Core Metrics -->
    <table class="metrics-table">
        <tr>
            <td>
                <div class="metric-label">Total Households</div>
                <div class="metric-value">{{ number_format($totalHouseholds) }}</div>
            </td>
            <td>
                <div class="metric-label">Total Population</div>
                <div class="metric-value">{{ number_format($totalMembers) }}</div>
            </td>
            <td>
                <div class="metric-label">Vulnerable Population</div>
                <div class="metric-value">{{ number_format($vulnerableCount) }}</div>
            </td>
            <td>
                <div class="metric-label">Vulnerability Density</div>
                <div class="metric-value">{{ number_format($vulnerabilityRatio, 1) }}%</div>
            </td>
        </tr>
    </table>

    <!-- Demographics -->
    <div class="section-title">Demographic & Vulnerability Distribution</div>
    <table class="data-table">
        <thead>
            <tr>
                <th>Category</th>
                <th class="text-center" style="width: 25%;">Count</th>
                <th class="text-center" style="width: 30%;">Percentage of Population</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td><strong>Children (&lt; 18 years)</strong></td>
                <td class="text-center">{{ number_format($childrenCount) }}</td>
                <td class="text-center">{{ $totalMembers > 0 ? round(($childrenCount / $totalMembers) * 100, 1) : 0 }}%</td>
            </tr>
            <tr>
                <td><strong>Senior Citizens (60+ years)</strong></td>
                <td class="text-center">{{ number_format($seniorsCount) }}</td>
                <td class="text-center">{{ $totalMembers > 0 ? round(($seniorsCount / $totalMembers) * 100, 1) : 0 }}%</td>
            </tr>
            <tr>
                <td><strong>Persons with Disability (PWD)</strong></td>
                <td class="text-center">{{ number_format($pwdCount) }}</td>
                <td class="text-center">{{ $totalMembers > 0 ? round(($pwdCount / $totalMembers) * 100, 1) : 0 }}%</td>
            </tr>
            <tr>
                <td><strong>Pregnant Women</strong></td>
                <td class="text-center">{{ number_format($pregnantCount) }}</td>
                <td class="text-center">{{ $totalMembers > 0 ? round(($pregnantCount / $totalMembers) * 100, 1) : 0 }}%</td>
            </tr>
            <tr>
                <td><strong>Working-Age Adults</strong></td>
                <td class="text-center">{{ number_format($adultsCount) }}</td>
                <td class="text-center">{{ $totalMembers > 0 ? round(($adultsCount / $totalMembers) * 100, 1) : 0 }}%</td>
            </tr>
        </tbody>
    </table>

    <!-- Sitio Risk Rankings -->
    <div class="section-title">Sitio Vulnerability Assessment & Rankings</div>
    <table class="data-table">
        <thead>
            <tr>
                <th>#</th>
                <th>Sitio / Purok</th>
                <th class="text-center">Households</th>
                <th class="text-center">Population</th>
                <th class="text-center">Vulnerable Count</th>
                <th class="text-right">Vulnerability Percentage</th>
            </tr>
        </thead>
        <tbody>
            @forelse($sitios as $idx => $s)
                <tr>
                    <td class="text-center">{{ $idx + 1 }}</td>
                    <td><strong>{{ $s->sitio_name }}</strong></td>
                    <td class="text-center">{{ $s->household_count }}</td>
                    <td class="text-center">{{ $s->population }}</td>
                    <td class="text-center">{{ $s->vulnerable_count }}</td>
                    <td class="text-right {{ $s->vulnerability_ratio_percent >= 50 ? 'badge-danger' : ($s->vulnerability_ratio_percent >= 25 ? 'badge-warning' : 'badge-success') }}">
                        {{ number_format($s->vulnerability_ratio_percent, 1) }}%
                    </td>
                </tr>
            @empty
                <tr>
                    <td colspan="6" class="text-center">No sitio records available.</td>
                </tr>
            @endforelse
        </tbody>
    </table>

    <!-- Sample Household Registry -->
    <div class="section-title">Household Registry Excerpt (First 20 Households)</div>
    <table class="data-table">
        <thead>
            <tr>
                <th>Household ID</th>
                <th>Household Name</th>
                <th>Sitio / Address</th>
                <th class="text-center">Members</th>
                <th class="text-center">Vulnerable</th>
                <th>Head of Household</th>
            </tr>
        </thead>
        <tbody>
            @forelse($households->take(20) as $hh)
                @php
                    $head = $hh->members->first(fn($m) => $m->is_household_head || strtolower($m->relation ?? '') === 'head');
                    $vuln = $hh->members->filter(fn($m) => $m->is_pwd || $m->is_pregnant || ($m->age !== null && ($m->age < 18 || $m->age >= 60)))->count();
                @endphp
                <tr>
                    <td><strong>{{ $hh->household_id }}</strong></td>
                    <td>{{ $hh->household_name }}</td>
                    <td>{{ $hh->address?->sitio?->sitio_name ?: ($hh->address?->purok_sitio ?: 'N/A') }}</td>
                    <td class="text-center">{{ $hh->members->count() }}</td>
                    <td class="text-center">{{ $vuln }}</td>
                    <td>{{ $head ? ($head->first_name . ' ' . $head->last_name) : '—' }}</td>
                </tr>
            @empty
                <tr>
                    <td colspan="6" class="text-center">No households registered.</td>
                </tr>
            @endforelse
        </tbody>
    </table>

    <!-- Sign-off Block -->
    <table class="signoff-table">
        <tr>
            <td>
                <div>Prepared by:</div>
                <div class="signoff-line"></div>
                <strong>SafeTrack Disaster Management Officer</strong><br>
                <span>Barangay {{ $barangay?->barangay_name ?? 'Mambaling' }}</span>
            </td>
            <td>
                <div>Attested & Approved:</div>
                <div class="signoff-line"></div>
                <strong>Punong Barangay / Barangay Head</strong><br>
                <span>Barangay {{ $barangay?->barangay_name ?? 'Mambaling' }}</span>
            </td>
        </tr>
    </table>

    <div class="footer">
        SafeTrack Community Vulnerability System &bull; Report strictly scoped to Barangay {{ $barangay?->barangay_name ?? 'Mambaling' }} &bull; Confirmed Official Document
    </div>

</body>
</html>
