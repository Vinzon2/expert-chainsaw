<?php

use Illuminate\Foundation\Application;
use Illuminate\Foundation\Configuration\Exceptions;
use Illuminate\Foundation\Configuration\Middleware;
use App\Http\Middleware\CheckRole;
use App\Http\Middleware\AdminMiddleware;
use Illuminate\Auth\AuthenticationException;
use Illuminate\Database\Eloquent\ModelNotFoundException;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;
use Symfony\Component\HttpKernel\Exception\HttpExceptionInterface;

return Application::configure(basePath: dirname(__DIR__))
    ->withRouting(
        web: __DIR__.'/../routes/web.php',
        api: __DIR__.'/../routes/api.php',
        commands: __DIR__.'/../routes/console.php',
        health: '/up',
    )
    ->withMiddleware(function (Middleware $middleware): void {
        $middleware->alias([
            'role'              => CheckRole::class,
            'admin'             => AdminMiddleware::class,
            'collaborative.api' => \App\Http\Middleware\ValidateExternalApiKey::class,
            'external.api.key'  => \App\Http\Middleware\ValidateExternalApiKey::class,
        ]);
    })
    ->withExceptions(function (Exceptions $exceptions): void {
        $exceptions->render(function (\Throwable $exception, Request $request) {
            $expectsJson = $request->expectsJson() || $request->is('api/*');
            if ($exception instanceof ValidationException
                || (!$expectsJson && $exception instanceof AuthenticationException)) {
                return null;
            }

            if ($exception instanceof AuthenticationException) {
                return response()->json([
                    'status' => 'unauthenticated',
                    'message' => 'Authentication required.',
                ], 401);
            }

            if ($exception instanceof ModelNotFoundException) {
                return response()->json([
                    'status' => 'not_found',
                    'message' => 'The requested record could not be found.',
                ], 404);
            }

            $status = $exception instanceof HttpExceptionInterface
                ? $exception->getStatusCode()
                : 500;

            if ($status < 400 || $status >= 600) {
                $status = 500;
            }

            $message = match ($status) {
                403 => 'You are not authorized to perform this action.',
                404 => 'The requested record could not be found.',
                405 => 'This operation is not available.',
                419 => 'Your session has expired. Please refresh the page and try again.',
                422 => 'The submitted information is invalid.',
                default => $status < 500
                    ? 'Unable to process the request. Please check your information and try again.'
                    : 'Unable to complete the request. Please try again.',
            };

            if (!$expectsJson) {
                return response()->view('errors.safe', [
                    'status' => $status,
                    'message' => $message,
                    'errors' => new \Illuminate\Support\ViewErrorBag(),
                ], $status);
            }

            return response()->json([
                'status' => match ($status) {
                    403 => 'forbidden',
                    404 => 'not_found',
                    405 => 'method_not_allowed',
                    419 => 'session_expired',
                    422 => 'validation_error',
                    default => $status >= 500 ? 'error' : 'request_error',
                },
                'message' => $message,
            ], $status);
        });
    })->create();
