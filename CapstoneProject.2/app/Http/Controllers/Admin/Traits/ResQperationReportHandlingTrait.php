<?php

namespace App\Http\Controllers\Admin\Traits;

use Illuminate\Http\Request;

trait ResQperationReportHandlingTrait
{
    public function requestRescuePdf(Request $request)
    {
        $validated = $request->validate([
            'event_id'            => ['nullable', 'string', 'max:255'],
            'event_name'          => ['nullable', 'string', 'max:255'],
            'sitio_id'            => ['nullable', 'string', 'max:120'],
            'sitio_name'          => ['nullable', 'string', 'max:120'],
            'included_sections'   => ['nullable', 'array', 'min:1', 'max:6'],
            'included_sections.*' => ['string', 'in:I,II,IV,V,VI,VII'],
            'format'              => ['nullable', 'string', 'in:pdf,csv,xlsx,excel'],
            'purpose'             => ['nullable', 'string', 'max:2000'],
            'reference'           => ['nullable', 'string', 'max:120'],
        ]);

        $format = strtolower((string) ($validated['format'] ?? 'pdf'));
        if ($format === 'excel') {
            $format = 'xlsx';
        }

        $params = [
            'report_type' => 'general',
            'format'      => $format,
        ];
        if (!empty($validated['event_id'])) {
            $params['event_id'] = $validated['event_id'];
        }
        if (!empty($validated['sitio_id'])) {
            $params['sitio_id'] = $validated['sitio_id'];
        }
        if (!empty($validated['included_sections'])) {
            $params['included_sections'] = $validated['included_sections'];
        }

        try {
            $generated = $this->resQperationReports->generateGeneralPdfReport($params);
            $eventLabel = trim((string) ($validated['event_name'] ?? ''));
            $sitioLabel = trim((string) ($validated['sitio_name'] ?? ''));
            $reportTitle = $eventLabel !== ''
                ? ($sitioLabel !== '' ? "{$eventLabel} ({$sitioLabel})" : $eventLabel)
                : 'General Report';

            $reports = session('resqperation_generated_reports', []);
            array_unshift($reports, [
                'report_type'    => $reportTitle,
                'format'         => strtoupper($format),
                'download_url'   => $generated['download_url'],
                'attachment_url' => $generated['attachment_url'],
                'created_at'     => now()->format('Y-m-d H:i'),
            ]);
            session(['resqperation_generated_reports' => array_slice($reports, 0, 10)]);

            return redirect()->route('admin.reports.rescue')->with('success', 'The ResQperation report is ready to download.');
        } catch (\RuntimeException $exception) {
            report($exception);
            return redirect()->route('admin.reports.rescue')->with('error', 'Unable to generate the ResQperation report right now: ' . $exception->getMessage());
        }
    }

    public function submitRescueReportRequest(Request $request)
    {
        $request->validate([
            'event_id'            => ['required', 'string', 'max:255'],
            'sitio_id'            => ['required', 'string', 'max:120'],
            'included_sections'   => ['required', 'array', 'min:1', 'max:6'],
            'included_sections.*' => ['string', 'in:I,II,IV,V,VI,VII'],
            'format'              => ['required', 'string', 'in:pdf,csv,xlsx,excel'],
            'purpose'             => ['required', 'string', 'max:2000'],
            'reference'           => ['nullable', 'string', 'max:120'],
        ]);

        try {
            $submitted = $this->resQperationReports->submitReportRequest([
                'event_id'          => $request->input('event_id'),
                'event_name'        => $request->input('event_name'),
                'sitio_id'          => $request->input('sitio_id'),
                'sitio_name'        => $request->input('sitio_name'),
                'included_sections' => $request->input('included_sections'),
                'format'            => $request->input('format'),
                'purpose'           => $request->input('purpose'),
                'reference'         => $request->input('reference'),
            ]);

            $requests = session('resqperation_report_requests', []);
            array_unshift($requests, $submitted);
            session(['resqperation_report_requests' => array_slice($requests, 0, 20)]);

            return redirect()->route('admin.reports.rescue')
                ->with('success', 'Situation report request submitted to ResQperation. Request ID: ' . $submitted['request_id'] . '. Awaiting operator review.');
        } catch (\Throwable $e) {
            report($e);
            return redirect()->route('admin.reports.rescue')->with('error', 'Unable to submit report request: ' . $e->getMessage());
        }
    }

    public function checkRescueReportStatus(string $requestId)
    {
        $requests = session('resqperation_report_requests', []);
        $index = null;
        $target = null;
        foreach ($requests as $i => $req) {
            if (($req['request_id'] ?? $req['id'] ?? null) === $requestId) {
                $index = $i;
                $target = $req;
                break;
            }
        }

        if ($target === null) {
            return redirect()->route('admin.reports.rescue')->with('error', 'Report request not found in your session.');
        }

        try {
            $updated = $this->resQperationReports->refreshRequestStatus($target);
            $requests[$index] = $updated;
            session(['resqperation_report_requests' => $requests]);

            $status = $updated['status'] ?? 'pending';
            if ($status === 'accepted') {
                $msg = !empty($updated['file_expired'])
                    ? 'The report request was accepted, but the download link has expired. Please contact the ResQperation operator to renew it.'
                    : 'The report request has been accepted by the ResQperation operator! You can now download the report.';
                return redirect()->route('admin.reports.rescue')->with('success', $msg);
            } elseif ($status === 'rejected') {
                return redirect()->route('admin.reports.rescue')->with('error', 'Report request was rejected by operator: ' . ($updated['decision_note'] ?? 'No reason provided'));
            } else {
                return redirect()->route('admin.reports.rescue')->with('info', 'Report request is still pending operator review. Please check again later.');
            }
        } catch (\Throwable $e) {
            report($e);
            return redirect()->route('admin.reports.rescue')->with('error', 'Failed to check report status: ' . $e->getMessage());
        }
    }

    public function downloadRescueReport(string $requestId)
    {
        $requests = session('resqperation_report_requests', []);
        $target = collect($requests)->first(fn($req) => ($req['request_id'] ?? $req['id'] ?? null) === $requestId);

        if ($target === null) {
            abort(404, 'Report request not found.');
        }

        $downloadUrl = $target['download_url'] ?? $target['file']['download_url'] ?? null;
        if (empty($downloadUrl)) {
            $err = !empty($target['file_expired'])
                ? 'The download link for this report has expired. Please contact the ResQperation operator to renew the file.'
                : 'Report file is not yet available for download.';
            return redirect()->route('admin.reports.rescue')->with('error', $err);
        }

        try {
            $fileData = $this->resQperationReports->downloadReportFile($downloadUrl);
            $format = strtolower($target['format'] ?? 'pdf');
            $extension = match ($format) { 'csv' => 'csv', 'xlsx', 'excel' => 'xlsx', default => 'pdf' };
            $fileName = $fileData['file_name'] ?: ('situation_report_' . $requestId . '.' . $extension);

            $disposition = request()->boolean('inline') ? 'inline' : 'attachment';

            return response($fileData['content'], 200, [
                'Content-Type' => $fileData['content_type'],
                'Content-Disposition' => $disposition . '; filename="' . $fileName . '"',
            ]);
        } catch (\Throwable $e) {
            report($e);
            return redirect()->route('admin.reports.rescue')->with('error', $e->getMessage());
        }
    }

    public function exportRescuePdf(Request $request)
    {
        return $this->downloadExternalPdf('rescue', 'Rescue Operations Reports', 'ResQperations', $this->reportFilters($request, ['incident_type' => 'nullable|string|max:100']));
    }
}
