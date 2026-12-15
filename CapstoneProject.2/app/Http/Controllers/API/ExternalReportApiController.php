<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Services\Reports\SafeTrackReportDataService;
use Barryvdh\DomPDF\Facade\Pdf;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;

class ExternalReportApiController extends Controller
{
    public function __construct(
        private readonly SafeTrackReportDataService $reportService
    ) {}

    public function handshake(): JsonResponse
    {
        return response()->json([
            'status'        => 'success',
            'source_system' => 'safetrack',
            'message'       => 'SafeTrack External Report API is online.',
            'timestamp'     => now()->toIso8601String(),
        ]);
    }

    public function summary(Request $request)
    {
        $data = $this->reportService->getData($request);

        if (strtolower((string) $request->query('format')) === 'pdf') {
            $slug     = Str::slug($data['barangay']?->barangay_name ?? 'mambaling');
            $fileName = "safetrack_{$slug}_report_" . now()->format('Y-m-d_His') . '.pdf';
            return Pdf::loadView('admin.reports.safetrack-pdf', $data)
                ->setPaper('a4', 'portrait')
                ->download($fileName);
        }

        return response()->json([
            'status'        => 'success',
            'source_system' => 'safetrack',
            'generated_at'  => now()->toIso8601String(),
            'barangay'      => $data['barangay']?->barangay_name ?? 'Mambaling',
            'summary'       => [
                'total_households'      => $data['totalHouseholds'],
                'total_population'      => $data['totalMembers'],
                'total_vulnerable'      => $data['vulnerableCount'],
                'vulnerability_percent' => $data['vulnerabilityRatio'],
                'children_count'        => $data['childrenCount'],
                'seniors_count'         => $data['seniorsCount'],
                'pwd_count'             => $data['pwdCount'],
                'pregnant_count'        => $data['pregnantCount'],
                'adults_count'          => $data['adultsCount'],
            ],
            'sitio_breakdown' => $data['sitios'],
        ]);
    }

    public function generate(Request $request): JsonResponse
    {
        $data     = $this->reportService->getData($request);
        $slug     = Str::slug($data['barangay']?->barangay_name ?? 'mambaling');
        $fileName = "safetrack_{$slug}_report_" . now()->format('Y-m-d_His') . '.pdf';

        $pdfContent = Pdf::loadView('admin.reports.safetrack-pdf', $data)
            ->setPaper('a4', 'portrait')
            ->output();

        Storage::disk('local')->put("external_reports/{$fileName}", $pdfContent);

        $apiKey      = config('app.external_system_api_key', 'safetrack_849201');
        $downloadUrl = url("/api/v1/external/reports/download/{$fileName}?api_key={$apiKey}");

        return response()->json([
            'status'        => 'success',
            'source_system' => 'safetrack',
            'report_type'   => $request->input('report_type', 'general'),
            'format'        => 'pdf',
            'file_name'     => $fileName,
            'download_url'  => $downloadUrl,
            'data'          => [
                'file_name'    => $fileName,
                'download_url' => $downloadUrl,
            ],
        ]);
    }

    public function download(string $fileName)
    {
        $safeName = basename($fileName);
        $path     = "external_reports/{$safeName}";

        if (!Storage::disk('local')->exists($path)) {
            return response()->json([
                'status'  => 'error',
                'message' => 'Requested report file was not found or has expired.',
            ], 404);
        }

        return response()->download(
            Storage::disk('local')->path($path),
            $safeName,
            ['Content-Type' => 'application/pdf']
        );
    }
}

