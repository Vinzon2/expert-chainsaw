<?php

namespace App\Services;

use App\Services\Traits\ChecksEndpointReachabilityTrait;
use Illuminate\Contracts\Pagination\LengthAwarePaginator as LengthAwarePaginatorContract;
use Illuminate\Http\Client\ConnectionException;
use Illuminate\Pagination\LengthAwarePaginator;
use Illuminate\Support\Arr;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;

class ExternalReportService
{
    use ChecksEndpointReachabilityTrait;

    public const DEFAULT_PER_PAGE = 50;

    public function getEvacuationReports(array $filters = [], bool $paginate = true): array
    {
        return $this->fetchReports('evatrack', 'EvaTrack', $filters, $paginate);
    }

    public function getRescueReports(array $filters = [], bool $paginate = true): array
    {
        return $this->fetchReports('resqperations', 'ResQperations', $filters, $paginate);
    }

    public function getLogisticsReports(array $filters = [], bool $paginate = true): array
    {
        return $this->fetchReports('trackingaid', 'TrackingAid', $filters, $paginate);
    }

    private function fetchReports(string $service, string $source, array $filters, bool $paginate = true): array
    {
        $apiUrl = config("services.{$service}.api_url");
        $baseUrl = rtrim((string) config("services.{$service}.base_url"), '/');
        $rootUrl = preg_replace('#/api(/v1)?$#', '', $baseUrl) ?: $baseUrl;
        $apiKey = config("services.{$service}.api_key");

        if (empty($apiUrl) && $baseUrl !== '') {
            $apiUrl = $rootUrl . '/api/v1/external/reports';
        }

        if (empty($apiUrl) || empty($apiKey)) {
            return $this->result(false, $paginate ? $this->emptyPaginator() : collect(), $source, 'API endpoint not configured yet.');
        }

        if (!$this->isEndpointReachable($apiUrl)) {
            return $this->result(false, $paginate ? $this->emptyPaginator() : collect(), $source, "{$source} is temporarily unavailable.");
        }

        $perPage = (int) ($filters['per_page'] ?? self::DEFAULT_PER_PAGE);
        if ($perPage <= 0) {
            $perPage = self::DEFAULT_PER_PAGE;
        }

        $currentPage = (int) ($filters['page'] ?? 1);
        if ($currentPage <= 0) {
            $currentPage = 1;
        }

        $queryParams = $filters;
        if ($paginate) {
            $queryParams['page'] = $currentPage;
            $queryParams['per_page'] = $perPage;
        }

        try {
            $request = Http::connectTimeout(2)->timeout(4);
            if (!empty($apiKey)) {
                $request = $request->withToken($apiKey)->withHeaders(['X-API-KEY' => $apiKey]);
            }

            $response = $request->get($apiUrl, $queryParams);
            if ($response->status() === 404 && $rootUrl !== '' && $apiUrl === $rootUrl . '/api/v1/external/reports') {
                $apiUrl = $rootUrl . '/api/reports';
                $response = $request->get($apiUrl, $queryParams);
            }

            // Fallback: If upstream API rejected page/per_page with 400 or 422, retry with original filters without them
            if (!$response->successful() && $paginate && in_array($response->status(), [400, 422], true)) {
                $stripped = Arr::except($queryParams, ['page', 'per_page']);
                $fallback = $request->get($apiUrl, $stripped);
                if ($fallback->successful()) {
                    $response = $fallback;
                }
            }
        } catch (ConnectionException $exception) {
            Log::warning("{$source} API connection failed.", ['exception' => $exception]);
            return $this->result(false, $paginate ? $this->emptyPaginator() : collect(), $source, "{$source} is temporarily unavailable. Please try again later.");
        }

        if (!$response->successful()) {
            Log::warning("{$source} API returned an unsuccessful response.", ['status' => $response->status()]);
            return $this->result(false, $paginate ? $this->emptyPaginator() : collect(), $source, "Unable to retrieve reports from {$source}. Please try again later.");
        }

        $payload = $response->json();
        if (!is_array($payload)) {
            return $this->invalidResponse($source, $paginate);
        }

        $items = $payload['data'] ?? $payload['reports'] ?? $payload;
        if (is_array($items) && isset($items['reports'])) {
            $items = $items['reports'];
        }

        if (!is_array($items)) {
            return $this->invalidResponse($source, $paginate);
        }

        if (Arr::isAssoc($items)) {
            if (isset($items['data']) && is_array($items['data'])) {
                $items = $items['data'];
            } else {
                $items = [$items];
            }
        }

        foreach ($items as $item) {
            if (!is_array($item) && !is_object($item)) {
                return $this->invalidResponse($source, $paginate);
            }
        }

        $collection = collect($items)->map(fn ($item) => (array) $item)->values();

        if (!$paginate) {
            return $this->result(true, $collection, $source, null);
        }

        // Check for server-side pagination metadata from the external API
        $apiTotal = null;
        if (isset($payload['total']) && is_numeric($payload['total'])) {
            $apiTotal = (int) $payload['total'];
        } elseif (isset($payload['meta']['total']) && is_numeric($payload['meta']['total'])) {
            $apiTotal = (int) $payload['meta']['total'];
        } elseif (isset($payload['pagination']['total']) && is_numeric($payload['pagination']['total'])) {
            $apiTotal = (int) $payload['pagination']['total'];
        }

        if (isset($payload['current_page']) && is_numeric($payload['current_page'])) {
            $currentPage = (int) $payload['current_page'];
        } elseif (isset($payload['meta']['current_page']) && is_numeric($payload['meta']['current_page'])) {
            $currentPage = (int) $payload['meta']['current_page'];
        } elseif (isset($payload['pagination']['page']) && is_numeric($payload['pagination']['page'])) {
            $currentPage = (int) $payload['pagination']['page'];
        }

        if (isset($payload['per_page']) && is_numeric($payload['per_page'])) {
            $perPage = (int) $payload['per_page'];
        } elseif (isset($payload['meta']['per_page']) && is_numeric($payload['meta']['per_page'])) {
            $perPage = (int) $payload['meta']['per_page'];
        } elseif (isset($payload['pagination']['per_page']) && is_numeric($payload['pagination']['per_page'])) {
            $perPage = (int) $payload['pagination']['per_page'];
        }

        if ($apiTotal !== null) {
            // Upstream API supported server-side pagination
            $pageItems = $collection;
            $totalCount = $apiTotal;
        } else {
            // Upstream API returned flat records; slice safely in-memory
            $totalCount = $collection->count();
            $pageItems = $collection->slice(($currentPage - 1) * $perPage, $perPage)->values();
        }

        $paginator = new LengthAwarePaginator(
            $pageItems,
            $totalCount,
            $perPage,
            $currentPage,
            [
                'path'  => LengthAwarePaginator::resolveCurrentPath(),
                'query' => request()->query() ?? [],
            ]
        );

        return $this->result(true, $paginator, $source, null);
    }

    private function invalidResponse(string $source, bool $paginate = true): array
    {
        Log::warning("{$source} API returned an invalid report response.");
        return $this->result(false, $paginate ? $this->emptyPaginator() : collect(), $source, "The response from {$source} is invalid. Please try again later.");
    }

    private function emptyPaginator(): LengthAwarePaginator
    {
        return new LengthAwarePaginator(
            [],
            0,
            self::DEFAULT_PER_PAGE,
            1,
            [
                'path'  => LengthAwarePaginator::resolveCurrentPath(),
                'query' => request()->query() ?? [],
            ]
        );
    }

    private function result(bool $connected, LengthAwarePaginatorContract|Collection $reports, string $source, ?string $error): array
    {
        $count = $reports instanceof LengthAwarePaginatorContract ? $reports->total() : $reports->count();

        return [
            'connected' => $connected,
            'reports'   => $reports,
            'count'     => $count,
            'source'    => $source,
            'error'     => $error,
        ];
    }

    public function getAllReportCounts(): array
    {
        $evacuation = $this->getEvacuationReports();
        $rescue = $this->getRescueReports();
        $logistics = $this->getLogisticsReports();

        return [
            'evacuation'           => $evacuation['count'],
            'rescue'               => $rescue['count'],
            'logistics'            => $logistics['count'],
            'any_connected'        => $evacuation['connected'] || $rescue['connected'] || $logistics['connected'],
            'evacuation_connected' => $evacuation['connected'],
            'rescue_connected'     => $rescue['connected'],
            'logistics_connected'  => $logistics['connected'],
        ];
    }
}
