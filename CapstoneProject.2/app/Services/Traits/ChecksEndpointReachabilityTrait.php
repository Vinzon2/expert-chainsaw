<?php

namespace App\Services\Traits;

trait ChecksEndpointReachabilityTrait
{
    protected function isEndpointReachable(string $url): bool
    {
        if (app()->environment('testing')) {
            return true;
        }

        $parts = parse_url($url);
        if (!isset($parts['host'])) {
            return false;
        }

        $host = $parts['host'];
        $port = $parts['port'] ?? (isset($parts['scheme']) && $parts['scheme'] === 'https' ? 443 : 80);

        $cacheKey = 'ext_reachable_' . md5("{$host}:{$port}");
        return cache()->remember($cacheKey, 20, function () use ($host, $port) {
            $prevTimeout = ini_get('default_socket_timeout');
            ini_set('default_socket_timeout', 1);
            $socket = @stream_socket_client("tcp://{$host}:{$port}", $errno, $errstr, 0.8, STREAM_CLIENT_CONNECT);
            ini_set('default_socket_timeout', $prevTimeout ?: 60);

            if ($socket) {
                fclose($socket);
                return true;
            }
            return false;
        });
    }

    protected function resolveDownloadUrl(string $downloadUrl, string $baseUrl): ?string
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
