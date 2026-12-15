<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>SafeTrack - Resident Directory</title>
    <style>
        body { font-family: Helvetica, Arial, sans-serif; font-size: 10px; color: #172b4d; margin: 20px; }
        .header { text-align: center; border-bottom: 2px solid #1a3a5c; padding-bottom: 10px; margin-bottom: 15px; }
        .header h1 { margin: 0; font-size: 16px; color: #1a3a5c; }
        .header p { margin: 3px 0 0; font-size: 10px; color: #5e6c84; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th { background: #f4f5f7; border: 1px solid #dfe1e6; padding: 6px; text-align: left; font-size: 9px; }
        td { border: 1px solid #dfe1e6; padding: 5px; font-size: 9px; }
        .text-center { text-align: center; }
        .footer { margin-top: 20px; font-size: 8px; color: #7a869a; text-align: right; }
    </style>
</head>
<body>
    <div class="header">
        <h1>SafeTrack Community Vulnerability System</h1>
        <p>Resident & Member Directory &bull; Exported {{ $exportDate->format('M d, Y h:i A') }}</p>
    </div>
    <table>
        <thead>
            <tr>
                <th>#</th>
                <th>Full Name</th>
                <th>Household ID</th>
                <th>Household Relationship</th>
                <th>Gender</th>
                <th class="text-center">Age</th>
                <th>Religion</th>
                <th>Vulnerability</th>
            </tr>
        </thead>
        <tbody>
            @foreach($members as $idx => $m)
                @php
                    $vulns = [];
                    if ($m->is_pwd) $vulns[] = 'PWD';
                    if ($m->is_pregnant) $vulns[] = 'Pregnant';
                    if ($m->age !== null && $m->age < 18) $vulns[] = 'Child';
                    if ($m->age !== null && $m->age >= 60) $vulns[] = 'Senior';
                @endphp
                <tr>
                    <td class="text-center">{{ $idx + 1 }}</td>
                    <td><strong>{{ $m->last_name }}, {{ $m->first_name }} {{ $m->middle_name }}</strong></td>
                    <td>{{ $m->household_id }}</td>
                    <td>{{ $m->is_household_head || strtolower($m->relation ?? '') === 'head' ? 'Head' : ($m->relation ?: 'Member') }}</td>
                    <td>{{ ucfirst($m->gender ?: 'N/A') }}</td>
                    <td class="text-center">{{ $m->age ?? '—' }}</td>
                    <td>{{ $m->religion ?: 'N/A' }}</td>
                    <td>{{ count($vulns) > 0 ? implode(', ', $vulns) : 'None' }}</td>
                </tr>
            @endforeach
        </tbody>
    </table>
    <div class="footer">SafeTrack Disaster Risk Profiling &bull; Official Document</div>
</body>
</html>
