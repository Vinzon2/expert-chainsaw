<?php

namespace App\Services;

use Illuminate\Http\Client\ConnectionException;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Storage;
use RuntimeException;
use Exception;

class EvaTrackReportService
{
    private const GENERATE_REPORT_PATH = '/api/v1/external/reports/generate';
    private const OPTIONS_PATH         = '/api/v1/external/reports/options';

    public const SECTION_LABELS = [
        'overview'     => ['numeral' => 'I',   'label' => 'I. Evacuation Operations Overview'],
        'centers'      => ['numeral' => 'II',  'label' => 'II. Status of Evacuation Centers & Units'],
        'demographics' => ['numeral' => 'III', 'label' => 'III. Evacuee Demographics & Vulnerable Groups'],
        'dromic'       => ['numeral' => 'IV',  'label' => 'IV. DROMIC Evacuated Households Master List'],
        'resources'    => ['numeral' => 'V',   'label' => 'V. Center Resource Requests Status'],
        'issues'       => ['numeral' => 'VI',  'label' => 'VI. Center Issue Reports'],
        'broadcasts'   => ['numeral' => 'VII', 'label' => 'VII. Emergency Alert Broadcasts'],
    ];

    protected string $baseUrl;
    protected string $apiKey;

    public function __construct()
    {
        $this->baseUrl = rtrim((string) config('services.evatrack.base_url', env('EVATRACK_BASE_URL', '')), '/');
        $this->apiKey  = (string) config('services.evatrack.api_key', env('EVATRACK_API_KEY', ''));
    }

    public function isConfigured(): bool
    {
        $endpoint = (string) config('services.evatrack.generate_report_url');
        return ($this->baseUrl !== '' || $endpoint !== '') && $this->apiKey !== '';
    }

    /**
     * Load dynamic events, evacuation centers, sitios, and sections from EvaTrack.
     *
     * @return array<string, mixed>
     */
    public function loadOptions(): array
    {
        $origin = $this->resolveBaseOrigin();
        if ($origin === '' || $this->apiKey === '') {
            throw new RuntimeException('EvaTrack API is not configured.');
        }

        try {
            $response = Http::acceptJson()
                ->connectTimeout(3)
                ->timeout(8)
                ->withHeaders(['X-API-KEY' => $this->apiKey])
                ->get($origin . self::OPTIONS_PATH);
        } catch (ConnectionException $exception) {
            Log::warning('EvaTrack options request failed.', ['exception' => $exception]);
            throw new RuntimeException('EvaTrack service host is temporarily unreachable.');
        }

        if (!$response->successful()) {
            throw new RuntimeException('EvaTrack options endpoint returned HTTP ' . $response->status() . '.');
        }

        $data = $response->json('data') ?? $response->json();
        return is_array($data) ? $data : [];
    }

    private function resolveBaseOrigin(): string
    {
        if ($this->baseUrl !== '') {
            return $this->baseUrl;
        }
        $endpoint = (string) config('services.evatrack.generate_report_url');
        if ($endpoint !== '') {
            $parts = parse_url($endpoint);
            if (!empty($parts['scheme']) && !empty($parts['host'])) {
                return $parts['scheme'] . '://' . $parts['host'] . (isset($parts['port']) ? ':' . $parts['port'] : '');
            }
        }
        return '';
    }

    public function generateGeneralPdfUrl(): string
    {
        return $this->generateGeneralPdfReport()['download_url'];
    }

    /**
     * Request EvaTrack's official BDRRMC Evacuation report (PDF or CSV) and return signed preview + attachment URLs.
     *
     * @param  array<string, mixed> $params
     * @return array{download_url: string, attachment_url: string, format: string, file_name: ?string}
     */
    public function generateGeneralPdfReport(array $params = []): array
    {
        $baseUrl = $this->baseUrl;
        $endpoint = (string) config('services.evatrack.generate_report_url');
        $apiKey = $this->apiKey;

        if ($endpoint === '' && $baseUrl !== '') {
            $endpoint = $baseUrl . self::GENERATE_REPORT_PATH;
        }

        if ($endpoint === '' || $apiKey === '') {
            Log::warning('EvaTrack report generation is not configured.');
            throw new RuntimeException('EvaTrack report generation is not configured.');
        }

        $format = in_array(strtolower((string) ($params['format'] ?? 'pdf')), ['pdf', 'csv'], true)
            ? strtolower((string) $params['format'])
            : 'pdf';

        $payload = array_filter([
            'report_type'       => 'general',
            'format'            => $format,
            'event_id'          => $params['event_id'] ?? null,
            'center_id'         => $params['center_id'] ?? null,
            'sitio_id'          => $params['sitio_id'] ?? null,
            'sections'          => $params['sections'] ?? null,
            'partner_reference' => $params['partner_reference'] ?? null,
        ], fn ($v) => $v !== null && $v !== '');

        try {
            $response = Http::acceptJson()
                ->connectTimeout(3)
                ->timeout(20)
                ->withHeaders(['X-API-KEY' => $apiKey])
                ->post($endpoint, $payload);
        } catch (ConnectionException $exception) {
            Log::warning('EvaTrack report generation request failed.', [
                'exception' => $exception,
            ]);
            throw new RuntimeException('EvaTrack is temporarily unavailable.');
        }

        if (!$response->successful()) {
            Log::warning('EvaTrack report generation returned an unsuccessful response.', [
                'status' => $response->status(),
                'body'   => $response->body(),
            ]);
            throw new RuntimeException('EvaTrack could not generate the report.');
        }

        $downloadUrl = $response->json('download_url');
        if (!is_string($downloadUrl) || trim($downloadUrl) === '') {
            Log::warning('EvaTrack report generation response did not contain a download URL.');
            throw new RuntimeException('EvaTrack returned an invalid report response.');
        }

        $downloadUrl = $this->resolveDownloadUrl(trim($downloadUrl), $baseUrl ?: $endpoint);
        if ($downloadUrl === null) {
            Log::warning('EvaTrack report generation returned an invalid download URL.');
            throw new RuntimeException('EvaTrack returned an invalid report response.');
        }

        $rawAttachmentUrl = $response->json('attachment_url');
        $attachmentUrl = is_string($rawAttachmentUrl) && trim($rawAttachmentUrl) !== ''
            ? ($this->resolveDownloadUrl(trim($rawAttachmentUrl), $baseUrl ?: $endpoint) ?? $downloadUrl)
            : $downloadUrl;

        return [
            'download_url'   => $downloadUrl,
            'attachment_url' => $attachmentUrl,
            'format'         => strtoupper($format),
            'file_name'      => $response->json('file_name'),
        ];
    }

    /**
     * Request a report from EvaTrack and save it locally.
     *
     * @param string $reportType ('demographics', 'dromic', 'utilization', etc.)
     * @param string $format ('pdf' or 'csv')
     * @param array $filters (e.g. ['start_date' => '2026-10-01', 'end_date' => '2026-10-08'])
     * @return string Local stored file path
     */
    public function fetchReport(string $reportType, string $format = 'pdf', array $filters = []): string
    {
        $response = Http::withHeaders([
            'X-API-KEY'    => $this->apiKey,
            'Content-Type' => 'application/json',
            'Accept'       => 'application/json',
        ])->timeout(30)->post("{$this->baseUrl}/api/v1/external/reports/generate", array_merge([
            'report_type' => $reportType,
            'format'      => $format,
        ], $filters));

        if (!$response->successful()) {
            throw new Exception("EvaTrack Error: " . ($response->json('message') ?? $response->body()));
        }

        $data = $response->json();
        $downloadUrl = $data['download_url'];
        $fileName    = $data['file_name'];

        $fileResponse = Http::timeout(60)->get($downloadUrl);

        if (!$fileResponse->successful()) {
            throw new Exception("Failed to download report from EvaTrack.");
        }

        $localPath = "external_reports/{$fileName}";
        Storage::disk('local')->put($localPath, $fileResponse->body());

        return $localPath;
    }

    private function resolveDownloadUrl(string $downloadUrl, string $baseUrl): ?string
    {
        if (str_starts_with($downloadUrl, '/')) {
            $baseParts = parse_url($baseUrl);
            if (!isset($baseParts['scheme'], $baseParts['host'])) {
                return null;
            }

            $origin = $baseParts['scheme'] . '://' . $baseParts['host'];
            if (isset($baseParts['port'])) {
                $origin .= ':' . $baseParts['port'];
            }

            $downloadUrl = $origin . $downloadUrl;
        }

        $parts = parse_url($downloadUrl);
        if (!is_array($parts)
            || !isset($parts['scheme'], $parts['host'])
            || !in_array(strtolower($parts['scheme']), ['http', 'https'], true)
            || filter_var($downloadUrl, FILTER_VALIDATE_URL) === false) {
            return null;
        }

        return $downloadUrl;
    }
}