<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>SafeTrack - Analytics Summary</title>
    <style>
        body { font-family: Helvetica, Arial, sans-serif; font-size: 11px; color: #172b4d; margin: 20px; }
        .header { text-align: center; border-bottom: 2px solid #1a3a5c; padding-bottom: 10px; margin-bottom: 20px; }
        .header h1 { margin: 0; font-size: 18px; color: #1a3a5c; }
        .header p { margin: 3px 0 0; font-size: 11px; color: #5e6c84; }
        .card { background: #f4f5f7; border: 1px solid #dfe1e6; padding: 15px; margin-bottom: 15px; border-radius: 4px; }
        .metric-title { font-size: 11px; font-weight: bold; color: #5e6c84; text-transform: uppercase; }
        .metric-value { font-size: 24px; font-weight: bold; color: #091e42; margin-top: 5px; }
        .footer { margin-top: 30px; font-size: 9px; color: #7a869a; text-align: right; }
    </style>
</head>
<body>
    <div class="header">
        <h1>SafeTrack Community Vulnerability System</h1>
        <p>Analytics Overview Summary &bull; Exported {{ $exportDate->format('M d, Y h:i A') }}</p>
    </div>
    
    <div class="card">
        <div class="metric-title">Total Registered Households</div>
        <div class="metric-value">{{ number_format($totalHouseholds) }}</div>
    </div>

    <div class="card">
        <div class="metric-title">Total Documented Residents</div>
        <div class="metric-value">{{ number_format($totalMembers) }}</div>
    </div>

    <div class="footer">SafeTrack Disaster Risk Profiling &bull; Official Document</div>
</body>
</html>
