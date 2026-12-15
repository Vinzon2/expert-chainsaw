<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Laravel\Sanctum\PersonalAccessToken;
use Symfony\Component\HttpFoundation\Response;

/**
 * ValidateExternalApiKey Middleware
 *
 * Enforces Machine-to-Machine (M2M) API Key security on external household endpoints.
 * External systems (such as EvaTrack or Rescue Subsystems) cannot access sensitive resident
 * and household information without first requesting an authorized API key from administrators.
 *
 * Authentication scheme:
 * - Header: 'X-API-KEY' (case-insensitive)
 * - Supported key sources:
 *   1. Pre-shared secret key in .env (EXTERNAL_SYSTEM_API_KEY) verified via hash_equals()
 *   2. Dedicated tokens issued to requesting partners via the Admin Token Manager
 */
class ValidateExternalApiKey
{
    public function handle(Request $request, Closure $next): Response
    {
        // 1. Extract API Key strictly from the X-API-KEY header (with query fallback if specified)
        $providedKey = $request->header('X-API-KEY')
            ?: $request->header('x-api-key')
            ?: $request->header('X-Api-Key')
            ?: $request->query('X-API-KEY')
            ?: $request->query('x-api-key')
            ?: $request->query('api_key');

        // If client attempted Bearer token authentication without X-API-KEY
        if (empty($providedKey) && !empty($request->bearerToken())) {
            return response()->json([
                'status'  => 'error',
                'message' => "API Bearer authentication is not supported for external household endpoints. Please supply your authorized API Key using the 'X-API-KEY' header.",
                'code'    => 401,
            ], 401);
        }

        // If no API key was provided
        if (empty($providedKey)) {
            return response()->json([
                'status'  => 'error',
                'message' => 'Unauthorized: Invalid or missing X-API-KEY header. Please request an authorized API key from the system administrators.',
                'code'    => 401,
            ], 401);
        }

        // 2. Verify against configured secret key in .env (timing-safe comparison)
        $validEnvKey = config('app.external_system_api_key', env('EXTERNAL_SYSTEM_API_KEY'));
        if (!empty($validEnvKey) && hash_equals((string) $validEnvKey, (string) $providedKey)) {
            $request->attributes->set('collaborator_name', 'EvaTrack External Partner');
            return $next($request);
        }

        // 3. Verify against issued Sanctum Personal Access Tokens (from Admin Token Manager)
        $accessToken = PersonalAccessToken::findToken($providedKey);
        if ($accessToken) {
            $accessToken->forceFill(['last_used_at' => now()])->save();
            $request->attributes->set('collaborator_name', $accessToken->name);
            $request->attributes->set('collaborator_token', $accessToken);
            return $next($request);
        }

        // 4. Invalid API Key rejected
        return response()->json([
            'status'  => 'error',
            'message' => 'Invalid or expired API Key. Access denied.',
            'code'    => 401,
        ], 401);
    }
}
