<?php

namespace App\Services\ResQperation\Traits;

use Illuminate\Http\Client\Response;
use Illuminate\Support\Facades\Log;
use RuntimeException;

trait ResQperationHttpErrorHandlerTrait
{
    public function isReachable(): bool
    {
        if (app()->environment('testing')) return true;

        $url = $this->getBaseUrl();
        if ($url === '') return false;

        $parts = parse_url($url);
        if (!isset($parts['host'])) return false;

        $host = $parts['host'];
        $port = $parts['port'] ?? (isset($parts['scheme']) && $parts['scheme'] === 'https' ? 443 : 80);
        $key  = 'resqperation_reachable_' . md5("{$host}:{$port}");

        return cache()->remember($key, 15, function () use ($host, $port) {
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

    protected function ensureConfiguredAndReachable(): void
    {
        if (!$this->isConfigured()) {
            Log::warning('ResQperation reports API is not configured.');
            throw new RuntimeException('ResQperation reports API base URL or API key is not configured.');
        }

        if (!$this->isReachable()) {
            Log::warning('ResQperation reports host is currently unreachable.');
            throw new RuntimeException('ResQperation system is temporarily unreachable.');
        }
    }

    protected function handleHttpErrors(Response $response, string $action): void
    {
        $status = $response->status();

        if ($status === 401) {
            Log::error("ResQperation {$action} unauthorized: invalid API key.");
            throw new RuntimeException('ResQperation API authentication failed. Please verify the API key.');
        }
        if ($status === 403) {
            throw new RuntimeException('Access to ResQperation endpoint was forbidden.');
        }
        if ($status === 404) {
            throw new RuntimeException('ResQperation endpoint not found.');
        }
        if ($status === 422) {
            $errors = $response->json('errors') ?? [];
            $messages = [];
            foreach ($errors as $fieldErrors) {
                if (is_array($fieldErrors)) {
                    $messages[] = implode(' ', $fieldErrors);
                }
            }
            $joined = !empty($messages) ? implode(' ', $messages) : ($response->json('message') ?? 'Validation failed.');
            throw new RuntimeException('ResQperation validation error: ' . $joined);
        }
        if ($status === 429) {
            $retryAfter = $response->header('Retry-After');
            $msg = 'ResQperation rate limit reached.';
            if ($retryAfter) $msg .= " Please retry after {$retryAfter} seconds.";
            throw new RuntimeException($msg);
        }
        if ($status >= 500) {
            Log::error("ResQperation server error during {$action}.", ['status' => $status, 'body' => $response->body()]);
            throw new RuntimeException('ResQperation server encountered an internal error. Please try again later.');
        }
        if (!$response->successful()) {
            Log::warning("ResQperation {$action} returned status {$status}.", ['body' => $response->body()]);
            throw new RuntimeException("ResQperation returned an unexpected error (HTTP {$status}).");
        }
    }
}
