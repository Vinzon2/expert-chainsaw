<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <title>{{ $title }}</title>
    <style>
        @page { margin: 32px; }
        body { color: #172b4d; font-family: DejaVu Sans, sans-serif; font-size: 10px; }
        h1 { color: #1a3a5c; font-size: 20px; margin: 0 0 5px; }
        .meta { color: #53657d; margin-bottom: 20px; }
        .report { border: 1px solid #d8e0e8; border-radius: 5px; margin: 0 0 16px; page-break-inside: avoid; }
        .report h2 { background: #edf1f5; border-bottom: 1px solid #d8e0e8; font-size: 12px; margin: 0; padding: 9px 11px; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border-bottom: 1px solid #e5eaf0; padding: 7px 10px; text-align: left; vertical-align: top; }
        th { color: #42526e; font-weight: bold; width: 28%; }
        td { word-wrap: break-word; white-space: pre-wrap; }
        tr:last-child th, tr:last-child td { border-bottom: 0; }
    </style>
</head>
<body>
    <h1>{{ $title }}</h1>
    <div class="meta">Source: {{ $source }} &nbsp;|&nbsp; Generated: {{ $generatedAt->format('M d, Y h:i A') }}</div>

    @foreach($reports as $report)
        <section class="report">
            <h2>Report {{ $loop->iteration }}</h2>
            <table>
                <tbody>
                    @foreach($report as $field => $value)
                        <tr>
                            <th>{{ \Illuminate\Support\Str::headline((string) $field) }}</th>
                            <td>@if(is_array($value) || is_object($value)){{ json_encode($value, JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE) }}@elseif(is_bool($value)){{ $value ? 'Yes' : 'No' }}@else{{ $value ?? '—' }}@endif</td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </section>
    @endforeach
</body>
</html>
