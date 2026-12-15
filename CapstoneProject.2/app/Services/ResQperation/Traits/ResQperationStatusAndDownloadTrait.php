<?php

namespace App\Services\ResQperation\Traits;

use Illuminate\Http\Client\ConnectionException;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;
use RuntimeException;

trait ResQperationStatusAndDownloadTrait
{
    public function checkStatus(string $statusUrl): array
    {
        if (trim($statusUrl) === '') {
            throw new RuntimeException('Status URL is missing.');
        }

        try {
            $response = Http::acceptJson()->connectTimeout(3)->timeout(10)->get($statusUrl);
        } catch (ConnectionException $e) {
            Log::warning('ResQperation status check failed: ' . $e->getMessage());
            throw new RuntimeException('Unable to reach ResQperation status endpoint.');
        }

        if ($response->status() === 403) throw new RuntimeException('Status URL is invalid or access was denied.');
        if ($response->status() === 404) throw new RuntimeException('Report request record was not found on ResQperation.');
        if ($response->status() === 429) {
            $retry = $response->header('Retry-After');
            throw new RuntimeException('Rate limit reached.' . ($retry ? " Please wait {$retry}s." : ''));
        }
        if (!$response->successful()) {
            throw new RuntimeException('Failed to retrieve status from ResQperation (HTTP ' . $response->status() . ').');
        }

        $data = $response->json('data') ?? $response->json() ?? [];
        return is_array($data) ? $data : [];
    }

    public function downloadReportFile(string $downloadUrl): array
    {
        if (trim($downloadUrl) === '') {
            throw new RuntimeException('Download URL is missing.');
        }

        try {
            $response = Http::connectTimeout(4)->timeout(30)->get($downloadUrl);
        } catch (ConnectionException $e) {
            Log::warning('ResQperation file download failed: ' . $e->getMessage());
            throw new RuntimeException('Unable to download report file from ResQperation.');
        }

        if ($response->status() === 403) throw new RuntimeException('The download link has expired or is invalid.');
        if ($response->status() === 404) throw new RuntimeException('The report file is no longer available on ResQperation.');
        if (!$response->successful()) throw new RuntimeException('Failed to download report file (HTTP ' . $response->status() . ').');

        $contentDisposition = $response->header('Content-Disposition') ?: '';
        $fileName = null;
        if (preg_match('/filename\*?=(?:UTF-8\'\')?["\']?([^"\';\r\n]+)["\']?/i', $contentDisposition, $matches)) {
            $fileName = basename(urldecode($matches[1]));
        }

        return [
            'content'      => $response->body(),
            'content_type' => $response->header('Content-Type') ?: 'application/octet-stream',
            'file_name'    => $fileName,
        ];
    }
}
