<?php

namespace App\Services\ResQperation;

use App\Services\ResQperation\Traits\ResQperationHttpErrorHandlerTrait;
use App\Services\ResQperation\Traits\ResQperationStatusAndDownloadTrait;
use Illuminate\Http\Client\ConnectionException;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;
use RuntimeException;

class ResQperationHttpClient
{
    use ResQperationHttpErrorHandlerTrait, ResQperationStatusAndDownloadTrait;

    private const HANDSHAKE_PATH       = '/external/reports/handshake';
    private const OPTIONS_PATH         = '/external/reports/options';
    private const GENERATE_PATH        = '/external/reports/generate';
    private const REPORT_REQUESTS_PATH = '/external/report-requests';

    public function getBaseUrl(): string
    {
        $baseUrl = (string) config('services.resqperations.base_url', '');
        if ($baseUrl === '') {
            $apiUrl = (string) config('services.resqperations.api_url', '');
            if ($apiUrl !== '') {
                $baseUrl = preg_replace('#/external/.*$#', '', $apiUrl);
            }
        }
        $baseUrl = rtrim($baseUrl, '/');

        if ($baseUrl !== '' && !str_ends_with($baseUrl, '/api/v1')) {
            $baseUrl .= str_ends_with($baseUrl, '/api') ? '/v1' : '/api/v1';
        }

        return $baseUrl;
    }

    public function getApiKey(): string
    {
        return (string) config('services.resqperations.api_key', '');
    }

    public function isConfigured(): bool
    {
        return $this->getBaseUrl() !== '' && $this->getApiKey() !== '';
    }

    public function handshake(): array
    {
        $this->ensureConfiguredAndReachable();
        $endpoint = $this->getBaseUrl() . self::HANDSHAKE_PATH;

        try {
            $response = Http::acceptJson()->connectTimeout(3)->timeout(8)
                ->withHeaders(['X-API-KEY' => $this->getApiKey(), 'Content-Type' => 'application/json'])
                ->post($endpoint, []);
        } catch (ConnectionException $e) {
            Log::warning('ResQperation handshake failed: ' . $e->getMessage());
            throw new RuntimeException('ResQperation server is temporarily unreachable.');
        }

        $this->handleHttpErrors($response, 'handshake');
        return $response->json() ?? [];
    }

    public function loadOptions(): array
    {
        $this->ensureConfiguredAndReachable();
        $endpoint = $this->getBaseUrl() . self::OPTIONS_PATH;

        try {
            $response = Http::acceptJson()->connectTimeout(3)->timeout(10)
                ->withHeaders(['X-API-KEY' => $this->getApiKey()])
                ->get($endpoint);
        } catch (ConnectionException $e) {
            Log::warning('ResQperation options failed: ' . $e->getMessage());
            throw new RuntimeException('ResQperation server is temporarily unreachable.');
        }

        $this->handleHttpErrors($response, 'options');
        $data = $response->json('data') ?? [];

        return [
            'events'           => $data['events'] ?? [],
            'sitios'           => $data['sitios'] ?? [],
            'sections'         => $data['sections'] ?? [],
            'formats'          => $data['formats'] ?? ['pdf', 'csv', 'xlsx'],
            'source_systems'   => $data['source_systems'] ?? ['safetrack'],
            'all_sitios_value' => (string) ($data['all_sitios_value'] ?? 'all'),
            'api_version'      => (string) ($data['api_version'] ?? '4.0'),
        ];
    }

    public function rawSubmitReportRequest(array $payload): array
    {
        $this->ensureConfiguredAndReachable();
        $endpoint = $this->getBaseUrl() . self::REPORT_REQUESTS_PATH;

        try {
            $response = Http::acceptJson()->connectTimeout(3)->timeout(12)
                ->withHeaders(['X-API-KEY' => $this->getApiKey(), 'Content-Type' => 'application/json'])
                ->post($endpoint, $payload);
        } catch (ConnectionException $e) {
            Log::warning('ResQperation submission failed: ' . $e->getMessage());
            throw new RuntimeException('ResQperation server is temporarily unreachable.');
        }

        if ($response->status() !== 202 && !$response->successful()) {
            $this->handleHttpErrors($response, 'report submission');
        }

        $data = $response->json();
        if (!is_array($data) || empty($data['request_id']) || empty($data['status_url'])) {
            Log::warning('ResQperation report submission returned invalid data.', ['data' => $data]);
            throw new RuntimeException('ResQperation returned an invalid submission response.');
        }

        return [
            'status'      => (string) ($data['status'] ?? 'pending'),
            'request_id'  => (string) $data['request_id'],
            'status_url'  => (string) $data['status_url'],
            'prepared_by' => $data['prepared_by'] ?? null,
            'file'        => is_array($data['file'] ?? null) ? $data['file'] : null,
            'message'     => $data['message'] ?? 'Request received. Awaiting operator review.',
        ];
    }

    /**
     * Request ResQperation's official general PDF report (matching EvaTrack's contract).
     *
     * @return array{download_url: string, attachment_url: string, file_name: string|null}
     */
    public function generateGeneralPdfReport(array $parameters = []): array
    {
        $this->ensureConfiguredAndReachable();
        $endpoint = $this->getBaseUrl() . self::GENERATE_PATH;

        $payload = array_merge([
            'report_type' => 'general',
            'format'      => 'pdf',
        ], $parameters);

        try {
            $response = Http::acceptJson()
                ->connectTimeout(3)
                ->timeout(30)
                ->withHeaders([
                    'X-API-KEY'    => $this->getApiKey(),
                    'Content-Type' => 'application/json',
                ])
                ->post($endpoint, $payload);
        } catch (ConnectionException $e) {
            Log::warning('ResQperation report generation failed: ' . $e->getMessage());
            throw new RuntimeException('ResQperation server is temporarily unreachable.');
        }

        if (!$response->successful()) {
            $this->handleHttpErrors($response, 'report generation');
        }

        $downloadUrl = $response->json('download_url');
        if (!is_string($downloadUrl) || trim($downloadUrl) === '') {
            Log::warning('ResQperation report generation response did not contain a download URL.', [
                'body' => $response->body(),
            ]);
            throw new RuntimeException('ResQperation returned an invalid report response.');
        }

        $attachmentUrl = $response->json('attachment_url');
        $attachmentUrl = is_string($attachmentUrl) && trim($attachmentUrl) !== ''
            ? trim($attachmentUrl)
            : trim($downloadUrl);

        return [
            'download_url'   => trim($downloadUrl),
            'attachment_url' => $attachmentUrl,
            'file_name'      => is_string($response->json('file_name')) ? $response->json('file_name') : null,
        ];
    }
}
