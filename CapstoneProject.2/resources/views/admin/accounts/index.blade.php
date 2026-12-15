@extends('layouts.admin')

@section('page_title', 'Accounts')
@section('page_icon')
    <i class="fas fa-users"></i>
@endsection

@push('styles')
<style>
    .st-accounts .records-heading {
        gap: 18px;
        align-items: center !important;
    }
    .st-accounts .records-title {
        color: #1a3a5c !important;
        font-size: 20px;
        font-weight: 750 !important;
        letter-spacing: -.35px;
    }
    .st-accounts .records-card {
        border: 1px solid #e2eaf1 !important;
        border-radius: 14px !important;
        box-shadow: 0 4px 16px rgba(15,35,56,.055) !important;
    }
    .st-accounts .filter-card .card-body { padding: 22px !important; }
    .st-accounts .account-table th {
        padding: 14px 16px !important;
        background: #f4f7fa !important;
        color: #536477 !important;
        border-bottom: 1px solid #e3eaf1 !important;
        font-size: 11px;
        letter-spacing: .45px;
        text-transform: uppercase;
    }
    .st-accounts .account-table td {
        padding: 14px 16px !important;
        border-bottom: 1px solid #edf1f5;
        color: #293b4d;
    }
    .st-accounts .account-table tbody tr:hover { background: #f7fafc; }
    .st-accounts .account-table .btn {
        min-width: 34px;
        border-radius: 7px;
    }
    .st-accounts .empty-records {
        padding: 58px 20px !important;
        color: #607184 !important;
    }
    .st-accounts .empty-records h5 {
        color: #1a3a5c !important;
        font-weight: 700;
    }
    .st-accounts .empty-records p { color: #6b7c8d !important; }
    @media (max-width: 768px) {
        .st-accounts .records-title { font-size: 18px; }
        .st-accounts .filter-card .card-body { padding: 16px !important; }
    }
</style>
@endpush

@section('content')
<div class="st-accounts">
<div class="row mb-4">
    <div class="col-12">
        <div class="records-heading" style="display: flex; justify-content: space-between; align-items: center;">
            <h5 class="records-title" style="margin: 0; font-weight: 600; color: #333;">
                Accounts ({{ $users->total() }})
            </h5>
            <a href="{{ route('admin.accounts.create') }}" class="btn btn-primary">
                <i class="fas fa-user-plus"></i> Add Account
            </a>
        </div>
    </div>
</div>

<!-- Filters -->
<div class="card records-card filter-card mb-4" style="background: white; border-radius: 12px; box-shadow: 0 2px 12px rgba(0,0,0,0.08); border: none;">
    <div class="card-body" style="padding: 20px;">
        <form method="GET" action="{{ route('admin.accounts.index') }}" class="row g-3">
            <div class="col-md-4">
                <input type="text" name="search" class="form-control" placeholder="Search by name, email, or username..."
                       value="{{ $filters['search'] ?? '' }}">
            </div>

            <div class="col-md-4">
                <select name="role" class="form-select">
                    <option value="">-- All Account Roles --</option>
                    @foreach($roles as $role)
                        <option value="{{ $role->name }}"
                            @if(($filters['role'] ?? '') == $role->name) selected @endif>
                            {{ ucfirst($role->name) }}
                        </option>
                    @endforeach
                </select>
            </div>

            <div class="col-md-4">
                <div style="display: flex; gap: 10px;">
                    <button type="submit" class="btn btn-primary flex-grow-1">
                        <i class="fas fa-search"></i> Search
                    </button>
                    <a href="{{ route('admin.accounts.index') }}" class="btn btn-secondary">
                        <i class="fas fa-redo"></i>
                    </a>
                </div>
            </div>
        </form>
    </div>
</div>

<!-- Accounts Table -->
<div class="card records-card">
    <div class="table-responsive">
        @if($users->count() > 0)
            <table class="table account-table" style="margin: 0;">
                <thead>
                    <tr style="background-color: #f8f9fa; border-bottom: 2px solid #dee2e6;">
                        <th style="font-weight: 600; color: #333; padding: 15px; white-space: nowrap;">Name</th>
                        <th style="font-weight: 600; color: #333; padding: 15px; white-space: nowrap;">Username</th>
                        <th style="font-weight: 600; color: #333; padding: 15px; white-space: nowrap;">Email</th>
                        <th style="font-weight: 600; color: #333; padding: 15px; white-space: nowrap;">Role</th>
                        <th style="font-weight: 600; color: #333; padding: 15px; white-space: nowrap;">Household</th>
                        <th style="font-weight: 600; color: #333; padding: 15px; white-space: nowrap;">Status</th>
                        <th style="font-weight: 600; color: #333; padding: 15px; text-align: center; white-space: nowrap;">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach($users as $user)
                        <tr style="border-bottom: 1px solid #f1f1f1;">
                            <td style="padding: 15px; vertical-align: middle;">
                                <strong style="color: #333;">{{ $user->name }}</strong>
                            </td>
                            <td style="padding: 15px; vertical-align: middle;">
                                <small style="color: #999;">{{ $user->username }}</small>
                            </td>
                            <td style="padding: 15px; vertical-align: middle;">
                                <small style="color: #999;">{{ $user->email }}</small>
                            </td>
                            <td style="padding: 15px; vertical-align: middle;">
                                <span class="badge" style="background-color: #1a3a5c; color: white;">
                                    {{ $user->role?->name ?? 'N/A' }}
                                </span>
                            </td>
                            <td style="padding: 15px; vertical-align: middle;">
                                <small style="color: #999;">
                                    {{ $user->household?->household_id ?? 'None' }}
                                </small>
                            </td>
                            <td style="padding: 15px; vertical-align: middle;">
                                @if($user->is_active)
                                    <span class="badge account-status account-status-active" style="background-color: #d4edda; color: #155724;">Active</span>
                                @else
                                    <span class="badge account-status account-status-inactive" style="background-color: #f8d7da; color: #721c24;">Inactive</span>
                                @endif
                            </td>
                            <td style="padding: 15px; vertical-align: middle; text-align: center; white-space: nowrap;">
                                <div style="display: flex; gap: 8px; justify-content: center; flex-wrap: nowrap;">
                                    @php
                                        $actor = auth()->user();
                                        // Edit: Captain and Super Admin can edit accounts
                                        // But only Super Admin can edit another Super Admin account.
                                        // Captain cannot edit Super Admin accounts.
                                        $canEditThis = $actor->canManageAccounts()
                                                       && (!$user->isSuperAdmin() || $actor->isSuperAdmin());
                                        // Delete: Only Super Admin can permanently delete accounts.
                                        // Captain cannot delete. Users cannot delete their own account.
                                        $canDeleteThis = $actor->isSuperAdmin()
                                                         && !$user->is($actor);
                                    @endphp
                                    @if($canEditThis)
                                        <a href="{{ route('admin.accounts.edit', $user) }}"
                                           class="btn btn-warning btn-sm" title="Edit">
                                            <i class="fas fa-edit"></i>
                                        </a>
                                    @endif
                                    @if($canDeleteThis)
                                        <form action="{{ route('admin.accounts.destroy', $user) }}"
                                               method="POST" style="display: inline;">
                                            @csrf
                                            @method('DELETE')
                                            <button type="submit" class="btn btn-danger btn-sm"
                                                    onclick="return confirm('Are you sure?')" title="Delete">
                                                 <i class="fas fa-trash"></i>
                                             </button>
                                        </form>
                                    @endif
                                </div>
                            </td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        @else
            <div class="empty-records" style="padding: 60px 20px; text-align: center;">
                <i class="fas fa-inbox" style="font-size: 48px; color: #ddd; margin-bottom: 20px; display: block;"></i>
                <h5 style="color: #999; margin-bottom: 10px;">No accounts found</h5>
                <p style="color: #bbb; margin-bottom: 20px;">Create your first account to get started.</p>
                <a href="{{ route('admin.accounts.create') }}" class="btn btn-primary">
                    <i class="fas fa-user-plus"></i> Create Account
                </a>
            </div>
        @endif
    </div>
</div>

<!-- Pagination -->
<div class="mt-4">
    {{ $users->links('pagination::bootstrap-5') }}
</div>
</div>
@endsection
