<?php

namespace App\Services;

use App\Services\ResQperation\ResQperationHttpClient;
use App\Services\ResQperation\ResQperationRequestValidator;
use RuntimeException;

class ResQperationReportService
{
    public const API_VERSION   = '4.0';
    public const SOURCE_SYSTEM = 'safetrack';

    public const VALID_SECTIONS = ResQperationRequestValidator::VALID_SECTIONS;
    public const SECTION_LABELS = [
        'I'   => 'I. Situation Overview',
        'II'  => 'II. Status of Affected Areas and Population',
        'IV'  => 'III. Damage Assessment',
        'V'   => 'IV. Search, Rescue and Retrieval Operations',
        'VI'  => 'V. Status of Evacuation Centers',
        'VII' => 'VI. Resources Status',
    ];
    public const VALID_FORMATS  = ResQperationRequestValidator::VALID_FORMATS;

    private ResQperationHttpClient $client;

    public function __construct(?ResQperationHttpClient $client = null)
    {
        $this->client = $client ?? new ResQperationHttpClient();
    }

    public function getBaseUrl(): string
    {
        return $this->client->getBaseUrl();
    }

    public function getApiKey(): string
    {
        return $this->client->getApiKey();
    }

    public function isConfigured(): bool
    {
        return $this->client->isConfigured();
    }

    public function isReachable(): bool
    {
        return $this->client->isReachable();
    }

    public function handshake(): array
    {
        return $this->client->handshake();
    }

    public function loadOptions(): array
    {
        return $this->client->loadOptions();
    }

    public function getOptions(): array
    {
        return $this->loadOptions();
    }

    public function generateGeneralPdfReport(array $parameters = []): array
    {
        return $this->client->generateGeneralPdfReport($parameters);
    }

    public function generateGeneralPdfUrl(array $parameters = []): string
    {
        return $this->generateGeneralPdfReport($parameters)['download_url'];
    }

    public function submitReportRequest(array $input): array
    {
        $val = ResQperationRequestValidator::validate($input);

        $payload = [
            'api_version'       => self::API_VERSION,
            'source_system'     => self::SOURCE_SYSTEM,
            'event_id'          => $val['eventId'],
            'sitio_id'          => $val['sitioId'],
            'included_sections' => $val['includedSections'],
            'format'            => $val['format'],
            'purpose'           => $val['purpose'],
        ];

        if ($val['reference'] !== null) {
            $payload['reference'] = $val['reference'];
        }

        $res = $this->client->rawSubmitReportRequest($payload);

        return [
            'id'            => $res['request_id'],
            'request_id'    => $res['request_id'],
            'status_url'    => $res['status_url'],
            'status'        => $res['status'] ?? 'pending',
            'api_version'   => self::API_VERSION,
            'source_system' => self::SOURCE_SYSTEM,
            'event_id'      => $val['eventId'],
            'event_name'    => $input['event_name'] ?? $val['eventId'],
            'sitio_id'      => $val['sitioId'],
            'sitio_name'    => $input['sitio_name'] ?? ($val['sitioId'] === 'all' ? 'All Sitios' : $val['sitioId']),
            'sections'      => $val['includedSections'],
            'format'        => strtoupper($val['format']),
            'purpose'       => $val['purpose'],
            'reference'     => $val['reference'],
            'prepared_by'   => $res['prepared_by'] ?? 'Emergency Operations Center: ResQperation System',
            'created_at'    => now()->format('Y-m-d H:i'),
            'decision_note' => null,
            'file'          => null,
        ];
    }

    public function refreshRequestStatus(array $storedRequest): array
    {
        $statusUrl = (string) ($storedRequest['status_url'] ?? '');
        if ($statusUrl === '') {
            throw new RuntimeException('Cannot check status: status URL is missing from stored request.');
        }

        $statusData = $this->client->checkStatus($statusUrl);
        $storedRequest['status'] = (string) ($statusData['status'] ?? $storedRequest['status'] ?? 'pending');

        if (array_key_exists('decision_note', $statusData)) {
            $storedRequest['decision_note'] = $statusData['decision_note'];
        }

        if (isset($statusData['file']) && is_array($statusData['file'])) {
            $storedRequest['file'] = $statusData['file'];
            if (!empty($statusData['file']['download_url'])) {
                $storedRequest['download_url'] = $statusData['file']['download_url'];
            }
            if (!empty($statusData['file']['expired'])) {
                $storedRequest['file_expired'] = true;
            }
        }

        if (!empty($statusData['prepared_by'])) {
            $storedRequest['prepared_by'] = $statusData['prepared_by'];
        }

        $storedRequest['last_checked_at'] = now()->format('Y-m-d H:i:s');
        return $storedRequest;
    }

    public function checkStatus(string $statusUrl): array
    {
        return $this->client->checkStatus($statusUrl);
    }

    public function downloadReportFile(string $downloadUrl): array
    {
        return $this->client->downloadReportFile($downloadUrl);
    }
}
