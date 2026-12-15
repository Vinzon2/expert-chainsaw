<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>SafeTrack - Household Registry</title>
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
        <p>Household Registry &bull; Exported {{ $exportDate->format('M d, Y h:i A') }}</p>
    </div>
    <table>
        <thead>
            <tr>
                <th>#</th>
                <th>Household ID</th>
                <th>Household Name</th>
                <th>Sitio / Purok</th>
                <th>Barangay</th>
                <th>Contact Number</th>
            </tr>
        </thead>
        <tbody>
            @foreach($households as $idx => $hh)
                <tr>
                    <td class="text-center">{{ $idx + 1 }}</td>
                    <td><strong>{{ $hh->household_id }}</strong></td>
                    <td>{{ $hh->household_name }}</td>
                    <td>{{ $hh->address?->sitio?->sitio_name ?: ($hh->address?->purok_sitio ?: 'N/A') }}</td>
                    <td>{{ $hh->address?->barangay?->barangay_name ?: 'Mambaling' }}</td>
                    <td>{{ $hh->contact_number ?: '—' }}</td>
                </tr>
            @endforeach
        </tbody>
    </table>
    <div class="footer">SafeTrack Disaster Risk Profiling &bull; Official Document</div>
</body>
</html>
