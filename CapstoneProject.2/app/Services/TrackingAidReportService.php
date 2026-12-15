<?php

namespace App\Services;

use App\Services\Traits\ChecksEndpointReachabilityTrait;
use Illuminate\Http\Client\ConnectionException;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;
use RuntimeException;

class TrackingAidReportService
{
    use ChecksEndpointReachabilityTrait;

    private const GENERATE_REPORT_PATH = '/api/v1/external/reports/generate';
    private const FALLBACK_GENERATE_PATH = '/api/reports/generate';

    public function generateGeneralPdfUrl(array $parameters = []): string
    {
        $baseUrl = rtrim((string) config('services.trackingaid.base_url'), '/');
        $endpoint = (string) config('services.trackingaid.generate_report_url');
        $apiKey = (string) config('services.trackingaid.api_key');

        if ($endpoint === '' && $baseUrl !== '') {
            $endpoint = $baseUrl . self::GENERATE_REPORT_PATH;
        }

        if ($endpoint === '' || $apiKey === '') {
            Log::warning('TrackingAid report generation is not configured.');
            throw new RuntimeException('TrackingAid report generation is not configured.');
        }

        $payload = array_merge([
            'report_type' => 'general',
            'format' => 'pdf',
        ], $parameters);

        if (!$this->isEndpointReachable($endpoint)) {
            Log::warning('TrackingAid host/port is not reachable.');
            throw new RuntimeException('TrackingAid is temporarily unavailable.');
        }

        $prevTimeout = ini_get('default_socket_timeout');
        ini_set('default_socket_timeout', 3);

        try {
            $response = Http::acceptJson()
                ->connectTimeout(3)
                ->timeout(8)
                ->withHeaders([
                    'X-API-KEY' => $apiKey,
                    'Authorization' => 'Bearer ' . $apiKey,
                ])
                ->post($endpoint, $payload);

            if ($response->status() === 404 && $baseUrl !== '' && $endpoint === $baseUrl . self::GENERATE_REPORT_PATH) {
                $endpoint = $baseUrl . self::FALLBACK_GENERATE_PATH;
                $response = Http::acceptJson()
                    ->connectTimeout(3)
                    ->timeout(8)
                    ->withHeaders([
                        'X-API-KEY' => $apiKey,
                        'Authorization' => 'Bearer ' . $apiKey,
                    ])
                    ->post($endpoint, $payload);
            }
        } catch (ConnectionException $exception) {
            Log::warning('TrackingAid report generation request failed.', ['exception' => $exception]);
            throw new RuntimeException('TrackingAid is temporarily unavailable.');
        } finally {
            ini_set('default_socket_timeout', $prevTimeout ?: 60);
        }

        if (!$response->successful()) {
            Log::warning('TrackingAid report generation returned an unsuccessful response.', [
                'status' => $response->status(),
                'body' => $response->body(),
            ]);
            throw new RuntimeException('TrackingAid could not generate the report.');
        }

        $downloadUrl = $response->json('download_url')
            ?? $response->json('data.download_url')
            ?? $response->json('url')
            ?? $response->json('data.url')
            ?? $response->json('file_url');

        if (!is_string($downloadUrl) || trim($downloadUrl) === '') {
            Log::warning('TrackingAid report generation response did not contain a download URL.', ['response' => $response->json()]);
            throw new RuntimeException('TrackingAid returned an invalid report response.');
        }

        $resolved = $this->resolveDownloadUrl(trim($downloadUrl), $baseUrl ?: $endpoint);
        if ($resolved === null) {
            Log::warning('TrackingAid report generation returned an invalid download URL.');
            throw new RuntimeException('TrackingAid returned an invalid report response.');
        }

        return $resolved;
    }
}
