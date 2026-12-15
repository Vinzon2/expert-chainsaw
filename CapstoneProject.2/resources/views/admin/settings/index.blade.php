@extends('layouts.admin')

@section('title', 'Settings - SafeTrack Admin')
@section('page_title', 'Settings')
@section('page_icon')
    <i class="fas fa-cog"></i>
@endsection

@push('styles')
<style>
    /* ── Settings page layout ── */
    .settings-nav {
        display: flex;
        gap: 6px;
        border-bottom: 2px solid rgba(0,0,0,0.06);
        padding-bottom: 0;
        margin-bottom: 28px;
        flex-wrap: wrap;
    }

    .settings-tab-btn {
        display: inline-flex;
        align-items: center;
        gap: 8px;
        padding: 10px 20px;
        border-radius: 8px 8px 0 0;
        font-size: 13.5px;
        font-weight: 600;
        background: transparent;
        border: none;
        border-bottom: 3px solid transparent;
        color: var(--text-muted);
        cursor: pointer;
        transition: all 0.2s ease;
        margin-bottom: -2px;
    }

    .settings-tab-btn:hover {
        color: var(--text-main);
        background: rgba(0,0,0,0.03);
    }

    .settings-tab-btn.active {
        color: #1f3042;
        border-bottom-color: #1f3042;
        background: rgba(31,48,66,0.05);
    }

    .settings-tab-btn i {
        font-size: 13px;
    }

    .settings-panel {
        display: none;
    }

    .settings-panel.active {
        display: block;
        animation: fadeIn 0.25s ease;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(6px); }
        to   { opacity: 1; transform: translateY(0); }
    }

    /* ── Password strength meter ── */
    .strength-bar-wrap {
        height: 6px;
        border-radius: 99px;
        background: #e2e8f0;
        margin-top: 8px;
        overflow: hidden;
    }

    .strength-bar {
        height: 100%;
        width: 0%;
        border-radius: 99px;
        transition: width 0.3s ease, background 0.3s ease;
    }

    .strength-label {
        font-size: 11px;
        margin-top: 4px;
        font-weight: 600;
    }

    /* ── Settings card wrapper ── */
    .settings-card {
        background: var(--card-bg, #fff);
        border-radius: var(--radius-lg);
        box-shadow: var(--shadow-sm);
        border: 1px solid var(--border);
        overflow: hidden;
    }

    .settings-card-header {
        padding: 18px 24px;
        border-bottom: 1px solid var(--border);
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .settings-card-header-icon {
        width: 36px;
        height: 36px;
        border-radius: 9px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 15px;
        flex-shrink: 0;
    }

    .settings-card-header h6 {
        font-size: 15px;
        font-weight: 700;
        margin: 0;
        color: var(--text-main);
    }

    .settings-card-header p {
        font-size: 12px;
        color: var(--text-muted);
        margin: 2px 0 0;
    }

    .settings-card-body {
        padding: 28px;
    }

    .settings-option-list {
        display: grid;
        grid-template-columns: repeat(2, minmax(0, 1fr));
        gap: 16px;
    }

    .settings-option {
        display: flex;
        align-items: center;
        gap: 16px;
        width: 100%;
        min-height: 92px;
        padding: 18px 20px;
        text-align: left;
        color: var(--text-main);
        background: var(--card-bg);
        border: 1px solid var(--border);
        border-radius: 12px;
        box-shadow: var(--shadow-sm);
        transition: border-color .18s ease, box-shadow .18s ease, transform .18s ease;
    }

    .settings-option:hover {
        border-color: #77cba6;
        box-shadow: var(--shadow-md);
        transform: translateY(-2px);
    }

    .settings-option-icon {
        display: grid;
        width: 44px;
        height: 44px;
        flex: 0 0 auto;
        place-items: center;
        color: #159962;
        background: #e8f7f0;
        border-radius: 11px;
    }

    .settings-option-copy {
        flex: 1;
        min-width: 0;
    }

    .settings-option-copy strong,
    .settings-option-copy small {
        display: block;
    }

    .settings-option-copy small {
        margin-top: 4px;
        color: var(--text-muted);
    }

    .settings-option-arrow {
        color: var(--text-muted);
    }

    .settings-back {
        margin: 0 24px 20px;
    }

    [hidden] {
        display: none !important;
    }

    @media (max-width: 640px) {
        .settings-option-list {
            grid-template-columns: 1fr;
        }
    }
</style>
@endpush

@section('content')
<div class="container-fluid px-0">

    @php($openSettingsPanel = $errors->any() ? 'password' : '')

    <section class="settings-card mb-4" id="settings-home" @if($openSettingsPanel) hidden @endif aria-label="Settings options">
        <div class="settings-card-header">
            <div class="settings-card-header-icon" style="background:#e8f7f0; color:#159962;">
                <i class="fas fa-sliders"></i>
            </div>
            <div>
                <h6>Settings</h6>
                <p>Choose an option to manage your SafeTrack experience.</p>
            </div>
        </div>
        <div class="settings-card-body">
            <div class="settings-option-list">
                <button type="button" class="settings-option" data-settings-open="appearance" aria-controls="panel-appearance">
                    <span class="settings-option-icon"><i class="fas fa-palette"></i></span>
                    <span class="settings-option-copy">
                        <strong>Appearance</strong>
                        <small>Choose Light Mode or Dark Mode</small>
                    </span>
                    <i class="fas fa-chevron-right settings-option-arrow" aria-hidden="true"></i>
                </button>
                <button type="button" class="settings-option" data-settings-open="password" aria-controls="panel-password">
                    <span class="settings-option-icon"><i class="fas fa-lock"></i></span>
                    <span class="settings-option-copy">
                        <strong>Change Password</strong>
                        <small>Update your account password</small>
                    </span>
                    <i class="fas fa-chevron-right settings-option-arrow" aria-hidden="true"></i>
                </button>
            </div>
        </div>
    </section>

    <section class="settings-panel" id="panel-appearance" @if($openSettingsPanel !== 'appearance') hidden @endif aria-labelledby="appearance-title">
        <div class="row justify-content-center">
            <div class="col-lg-8 col-md-10">
                <div class="settings-card">
                    <div class="settings-card-header">
                        <div class="settings-card-header-icon" style="background:#e8f7f0; color:#159962;">
                            <i class="fas fa-palette"></i>
                        </div>
                        <div>
                            <h6 id="appearance-title">Appearance</h6>
                            <p>Choose the display mode for SafeTrack on this browser.</p>
                        </div>
                    </div>
                    <div class="settings-card-body">
                        @php($activeTheme = request()->cookie('safetrack-theme', 'light'))
                        <div class="theme-preference" role="group" aria-label="Color theme">
                            <button type="button" class="theme-choice {{ $activeTheme !== 'dark' ? 'is-selected' : '' }}" data-theme-choice="light" aria-pressed="{{ $activeTheme !== 'dark' ? 'true' : 'false' }}">
                                <span class="theme-choice-icon"><i class="fas fa-sun"></i></span>
                                <span>
                                    <strong>Light Mode</strong>
                                    <small>Bright, clear surfaces</small>
                                </span>
                            </button>
                            <button type="button" class="theme-choice {{ $activeTheme === 'dark' ? 'is-selected' : '' }}" data-theme-choice="dark" aria-pressed="{{ $activeTheme === 'dark' ? 'true' : 'false' }}">
                                <span class="theme-choice-icon"><i class="fas fa-moon"></i></span>
                                <span>
                                    <strong>Dark Mode</strong>
                                    <small>Comfortable low-light viewing</small>
                                </span>
                            </button>
                        </div>
                        <p data-theme-status role="status" aria-live="polite">{{ $activeTheme === 'dark' ? 'Dark' : 'Light' }} mode is active.</p>
                    </div>
                    <button type="button" class="btn btn-outline-secondary btn-sm settings-back" data-settings-back>
                        <i class="fas fa-arrow-left me-1"></i> Back to Settings
                    </button>
                </div>
            </div>
        </div>
    </section>

    {{-- Change Password Form --}}
    <section class="settings-panel" id="panel-password" @if($openSettingsPanel !== 'password') hidden @endif aria-labelledby="password-title">
        <div class="row justify-content-center">
            <div class="col-lg-6 col-md-8">
                <div class="settings-card">
                    <div class="settings-card-header">
                        <div class="settings-card-header-icon" style="background:#eaf2f7; color:#1a3a5c;">
                            <i class="fas fa-lock"></i>
                        </div>
                        <div>
                            <h6 id="password-title">Change Password</h6>
                            <p>Update your account password. Use a strong, unique password.</p>
                        </div>
                    </div>
                    <div class="settings-card-body">
                        <form method="POST" action="{{ route('admin.settings.update-password') }}" id="change-password-form">
                            @csrf

                            {{-- Current Password --}}
                            <div class="mb-4">
                                <label for="current_password" class="form-label">Current Password</label>
                                <div class="input-group">
                                    <input type="password"
                                           class="form-control @error('current_password') is-invalid @enderror"
                                           id="current_password"
                                           name="current_password"
                                           placeholder="Enter your current password"
                                           required autofocus>
                                    <button class="btn btn-outline-secondary toggle-pwd" type="button" tabindex="-1"
                                            data-target="current_password" aria-label="Toggle password visibility">
                                        <i class="fas fa-eye-slash"></i>
                                    </button>
                                </div>
                                @error('current_password')
                                    <div class="invalid-feedback d-block">{{ $message }}</div>
                                @enderror
                            </div>

                            {{-- New Password --}}
                            <div class="mb-3">
                                <label for="password" class="form-label">New Password</label>
                                <div class="input-group">
                                    <input type="password"
                                           class="form-control @error('password') is-invalid @enderror"
                                           id="password"
                                           name="password"
                                           placeholder="Minimum 8 chars, uppercase, number"
                                           oninput="checkStrength(this.value)"
                                           required>
                                    <button class="btn btn-outline-secondary toggle-pwd" type="button" tabindex="-1"
                                            data-target="password" aria-label="Toggle password visibility">
                                        <i class="fas fa-eye-slash"></i>
                                    </button>
                                </div>
                                {{-- Strength meter --}}
                                <div class="strength-bar-wrap mt-2">
                                    <div class="strength-bar" id="strength-bar"></div>
                                </div>
                                <div class="strength-label text-muted" id="strength-label">Enter a password</div>
                                @error('password')
                                    <div class="invalid-feedback d-block">{{ $message }}</div>
                                @enderror
                            </div>

                            {{-- Confirm New Password --}}
                            <div class="mb-4">
                                <label for="password_confirmation" class="form-label">Confirm New Password</label>
                                <div class="input-group">
                                    <input type="password"
                                           class="form-control"
                                           id="password_confirmation"
                                           name="password_confirmation"
                                           placeholder="Re-enter new password"
                                           required>
                                    <button class="btn btn-outline-secondary toggle-pwd" type="button" tabindex="-1"
                                            data-target="password_confirmation" aria-label="Toggle password visibility">
                                        <i class="fas fa-eye-slash"></i>
                                    </button>
                                </div>
                            </div>

                            {{-- Requirements hint --}}
                            <div class="alert alert-info" style="font-size:12.5px; padding: 10px 14px;">
                                <i class="fas fa-info-circle me-1"></i>
                                Password must be at least <strong>8 characters</strong> and include
                                <strong>uppercase &amp; lowercase letters</strong> and at least one <strong>number</strong>.
                            </div>

                            <button type="submit" class="btn btn-primary w-100" style="padding: 12px; margin-top: 4px;">
                                <i class="fas fa-save me-2"></i> Update Password
                            </button>
                        </form>
                    </div>
                    <button type="button" class="btn btn-outline-secondary btn-sm settings-back" data-settings-back>
                        <i class="fas fa-arrow-left me-1"></i> Back to Settings
                    </button>
                </div>
            </div>
        </div>
    </section>

</div>
@endsection

@push('scripts')
<script>
    const settingsHome = document.getElementById('settings-home');
    const settingsPanels = {
        appearance: document.getElementById('panel-appearance'),
        password: document.getElementById('panel-password')
    };

    function showSettingsPanel(name) {
        const showHome = !name || !settingsPanels[name];
        settingsHome.hidden = !showHome;
        Object.entries(settingsPanels).forEach(([panelName, panel]) => {
            const isVisible = !showHome && panelName === name;
            panel.hidden = !isVisible;
            panel.classList.toggle('active', isVisible);
        });
        if (name === 'appearance') {
            window.SafeTrackTheme?.syncThemeUI();
        }
    }

    document.querySelectorAll('[data-settings-open]').forEach((button) => {
        button.addEventListener('click', () => showSettingsPanel(button.dataset.settingsOpen));
    });

    document.querySelectorAll('[data-settings-back]').forEach((button) => {
        button.addEventListener('click', () => showSettingsPanel(''));
    });

    @if($openSettingsPanel)
        showSettingsPanel(@json($openSettingsPanel));
    @endif

    /* ─── Password visibility toggle ─── */
    document.querySelectorAll('.toggle-pwd').forEach(btn => {
        btn.addEventListener('click', function () {
            const targetId = this.dataset.target;
            const input    = document.getElementById(targetId);
            const icon     = this.querySelector('i');
            if (input.type === 'password') {
                input.type = 'text';
                icon.classList.replace('fa-eye-slash', 'fa-eye');
            } else {
                input.type = 'password';
                icon.classList.replace('fa-eye', 'fa-eye-slash');
            }
        });
    });

    /* ─── Password strength meter ─── */
    function checkStrength(val) {
        const bar   = document.getElementById('strength-bar');
        const label = document.getElementById('strength-label');

        let score = 0;
        if (val.length >= 8)                score++;
        if (/[A-Z]/.test(val))              score++;
        if (/[a-z]/.test(val))              score++;
        if (/[0-9]/.test(val))              score++;
        if (/[^A-Za-z0-9]/.test(val))       score++;

        const map = {
            0: { w: '0%',   c: '#ef4444', t: 'Enter a password' },
            1: { w: '20%',  c: '#ef4444', t: 'Very Weak' },
            2: { w: '40%',  c: '#f59e0b', t: 'Weak' },
            3: { w: '60%',  c: '#eab308', t: 'Fair' },
            4: { w: '80%',  c: '#22c55e', t: 'Strong' },
            5: { w: '100%', c: '#10b981', t: 'Very Strong' },
        };

        const entry = map[score] || map[0];
        bar.style.width      = entry.w;
        bar.style.background = entry.c;
        label.textContent    = entry.t;
        label.style.color    = entry.c;
    }
</script>
@endpush
