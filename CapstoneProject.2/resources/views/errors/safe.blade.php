@extends('layouts.auth')

@section('title', 'Request error')

@section('content')
<div class="auth-shell">
    <div class="auth-card">
        <div class="auth-card-top"></div>
        <div class="auth-card-body" style="padding: 32px;">
            <div class="text-center">
                <div class="mb-3" style="font-size: 42px; color: #1a3a5c;">
                    <i class="fas fa-circle-exclamation" aria-hidden="true"></i>
                </div>
                <p class="text-muted mb-2">Error {{ $status }}</p>
                <h1 class="h4 mb-3">We couldn't complete your request</h1>
                <p class="mb-4">{{ $message }}</p>
                @auth
                    <a class="btn btn-primary" href="{{ route('dashboard') }}">Return to dashboard</a>
                @else
                    <a class="btn btn-primary" href="{{ route('login') }}">Return to login</a>
                @endauth
            </div>
        </div>
    </div>
</div>
@endsection
