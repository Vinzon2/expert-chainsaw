<?php

namespace App\Http\Controllers\Admin\Traits;

use Barryvdh\DomPDF\Facade\Pdf;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;

trait ExternalReportManagementTrait
{
    use ResQperationReportHandlingTrait;

    public function requestEvacuationPdf(Request $request)
    {
        $validated = $request->validate([
            'event_id'            => 'nullable|string|max:120',
            'event_name'          => 'nullable|string|max:150',
            'center_id'           => 'nullable|string|max:120',
            'sitio_id'            => 'nullable|string|max:120',
            'included_sections'   => 'nullable|array|min:1',
            'included_sections.*' => 'string|in:overview,centers,demographics,dromic,resources,issues,broadcasts',
            'format'              => 'nullable|string|in:pdf,csv',
            'reference'           => 'nullable|string|max:120',
        ]);

        try {
            $sections = !empty($validated['included_sections'])
                ? implode(',', $validated['included_sections'])
                : null;

            $generated = $this->evaTrackReports->generateGeneralPdfReport([
                'event_id'          => $validated['event_id'] ?? 'all',
                'center_id'         => $validated['center_id'] ?? 'all',
                'sitio_id'          => $validated['sitio_id'] ?? 'all',
                'sections'          => $sections,
                'format'            => $validated['format'] ?? 'pdf',
                'partner_reference' => $validated['reference'] ?? null,
            ]);

            $eventLabel = trim((string) ($validated['event_name'] ?? ''));
            $reportTitle = $eventLabel !== '' && strtolower($eventLabel) !== 'all disaster events'
                ? "BDRRMC Evacuation Report — {$eventLabel}"
                : 'BDRRMC Evacuation Operations Report';

            $reports = session('evatrack_generated_reports', []);
            array_unshift($reports, [
                'report_type'    => $reportTitle,
                'format'         => $generated['format'] ?? strtoupper((string) ($validated['format'] ?? 'PDF')),
                'download_url'   => $generated['download_url'],
                'attachment_url' => $generated['attachment_url'],
                'created_at'     => now()->format('Y-m-d H:i'),
            ]);
            session(['evatrack_generated_reports' => array_slice($reports, 0, 10)]);

            return redirect()->route('admin.reports.evacuation')->with('success', 'The EvaTrack report is ready to download.');
        } catch (\RuntimeException $exception) {
            report($exception);
            return redirect()->route('admin.reports.evacuation')->with('error', 'Unable to generate the EvaTrack report right now: ' . $exception->getMessage());
        }
    }

    public function requestLogisticsPdf(Request $request)
    {
        $this->reportFilters($request);
        try {
            $downloadUrl = $this->trackingAidReports->generateGeneralPdfUrl();
            $reports = session('trackingaid_generated_reports', []);
            array_unshift($reports, ['report_type' => 'General Report', 'format' => 'PDF', 'download_url' => $downloadUrl, 'created_at' => now()->format('Y-m-d H:i')]);
            session(['trackingaid_generated_reports' => array_slice($reports, 0, 10)]);

            return redirect()->route('admin.reports.logistics')->with('success', 'The TrackingAid report is ready to download.');
        } catch (\RuntimeException $exception) {
            report($exception);
            $filters = $this->reportFilters($request, ['resource_type' => 'nullable|string|max:100', 'urgency' => 'nullable|string|max:50']);
            $result = $this->externalReports->getLogisticsReports($filters);
            if ($result['connected'] && $result['reports']->isNotEmpty()) {
                return $this->requestExternalPdf($request, 'logistics', 'Logistics Reports', 'TrackingAid', ['resource_type' => 'nullable|string|max:100', 'urgency' => 'nullable|string|max:50']);
            }
            return redirect()->route('admin.reports.logistics')->with('error', 'Unable to generate the TrackingAid report right now. Please try again later.');
        }
    }

    public function downloadGeneratedReport(string $type, string $id)
    {
        abort_unless(in_array($type, ['rescue', 'logistics'], true) && Str::isUuid($id), 404);
        $report = collect(session("generated_reports.{$type}", []))->firstWhere('id', $id);
        abort_if(!$report, 404, 'The requested report could not be found.');

        $path = "generated-reports/" . auth()->id() . "/{$type}/{$id}.pdf";
        abort_unless(Storage::disk('local')->exists($path), 404, 'The requested report could not be found.');

        if (request()->boolean('inline')) {
            return Storage::disk('local')->response($path, $report['file_name'], [
                'Content-Type'        => 'application/pdf',
                'Content-Disposition' => 'inline; filename="' . $report['file_name'] . '"',
            ]);
        }

        return Storage::disk('local')->download($path, $report['file_name']);
    }

    private function requestExternalPdf(Request $request, string $type, string $title, string $source, array $additionalRules = [])
    {
        $filters = $this->reportFilters($request, $additionalRules);
        $result = match ($type) {
            'rescue' => $this->externalReports->getRescueReports($filters, false),
            'logistics' => $this->externalReports->getLogisticsReports($filters, false),
        };

        if (!$result['connected'] || $result['reports']->isEmpty()) {
            return redirect()->route("admin.reports.{$type}", $filters)->with('error', "Unable to prepare the {$source} report right now. Please try again later.");
        }

        try {
            $id = (string) Str::uuid();
            $fileName = Str::slug($source) . '_reports_' . now()->format('Y-m-d_His') . '.pdf';
            $path = "generated-reports/" . auth()->id() . "/{$type}/{$id}.pdf";
            $contents = Pdf::loadView('admin.reports.external-pdf', ['title' => $title, 'source' => $source, 'reports' => $result['reports'], 'generatedAt' => now()])->setPaper('a4', 'portrait')->output();

            if (!Storage::disk('local')->put($path, $contents)) {
                throw new \RuntimeException('Generated report could not be stored.');
            }
        } catch (\Exception $exception) {
            report($exception);
            return redirect()->route("admin.reports.{$type}", $filters)->with('error', "Unable to prepare the {$source} report right now. Please try again later.");
        }

        $generatedReports = session("generated_reports.{$type}", []);
        array_unshift($generatedReports, ['id' => $id, 'report_type' => $title, 'format' => 'PDF', 'file_name' => $fileName, 'created_at' => now()->format('Y-m-d H:i')]);

        foreach (array_slice($generatedReports, 10) as $expired) {
            if (isset($expired['id']) && Str::isUuid($expired['id'])) {
                Storage::disk('local')->delete("generated-reports/" . auth()->id() . "/{$type}/{$expired['id']}.pdf");
            }
        }
        session(["generated_reports.{$type}" => array_slice($generatedReports, 0, 10)]);

        return redirect()->route("admin.reports.{$type}", $filters)->with('success', "The {$source} report is ready to download.");
    }

    public function exportLogisticsPdf(Request $request)
    {
        return $this->downloadExternalPdf('logistics', 'Logistics Reports', 'TrackingAid', $this->reportFilters($request, ['resource_type' => 'nullable|string|max:100', 'urgency' => 'nullable|string|max:50']));
    }

    private function downloadExternalPdf(string $type, string $title, string $source, array $filters)
    {
        $result = match ($type) {
            'evacuation' => $this->externalReports->getEvacuationReports($filters, false),
            'rescue'     => $this->externalReports->getRescueReports($filters, false),
            'logistics'  => $this->externalReports->getLogisticsReports($filters, false),
        };

        abort_unless($result['connected'], 503, $result['error'] ?? 'The report API is unavailable.');
        abort_if($result['reports']->isEmpty(), 404, 'There are no API reports to download.');

        $filename = Str::slug($source) . '_reports_' . now()->format('Y-m-d_His') . '.pdf';
        return Pdf::loadView('admin.reports.external-pdf', ['title' => $title, 'source' => $source, 'reports' => $result['reports'], 'generatedAt' => now()])->setPaper('a4', 'portrait')->download($filename);
    }

    private function reportFilters(Request $request, array $additionalRules = []): array
    {
        return $request->validate(array_merge([
            'status'    => 'nullable|string|max:50',
            'date_from' => 'nullable|date',
            'date_to'   => 'nullable|date|after_or_equal:date_from',
            'page'      => 'nullable|integer|min:1',
            'per_page'  => 'nullable|integer|min:1|max:100',
            'search'    => 'nullable|string|max:100',
            'sort_by'   => 'nullable|string|max:50',
            'sort_dir'  => 'nullable|string|in:asc,desc,ASC,DESC',
        ], $additionalRules));
    }
}
