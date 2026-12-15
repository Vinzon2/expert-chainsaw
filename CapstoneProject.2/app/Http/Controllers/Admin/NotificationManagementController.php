<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Http\Requests\Admin\StoreNotificationRequest;
use App\Models\Notification;
use App\Models\Role;
use App\Models\User;
use Illuminate\Http\Request;

class NotificationManagementController extends Controller
{
    public function index(Request $request)
    {
        $filters = $request->only(['status', 'channel', 'start_date', 'end_date']);
        $query = Notification::query();

        if (!empty($filters['status'])) $query->where('status', $filters['status']);
        if (!empty($filters['channel'])) $query->where('channel', $filters['channel']);
        if (!empty($filters['start_date'])) $query->whereDate('created_at', '>=', $filters['start_date']);
        if (!empty($filters['end_date'])) $query->whereDate('created_at', '<=', $filters['end_date']);

        $byChannel = Notification::groupBy('channel')
            ->selectRaw('channel, COUNT(*) as count')
            ->pluck('count', 'channel');

        return view('admin.notifications.index', [
            'notifications'      => $query->with('user')->latest('created_at')->paginate(20),
            'filters'            => $filters,
            'totalNotifications' => Notification::count(),
            'sentCount'          => Notification::where('status', 'sent')->count(),
            'failedCount'        => Notification::where('status', 'failed')->count(),
            'pendingCount'       => Notification::where('status', 'pending')->count(),
            'byChannel'          => $byChannel,
        ]);
    }

    public function show(Notification $notification)
    {
        $notification->load('user');
        return view('admin.notifications.show', ['notification' => $notification]);
    }

    public function create()
    {
        return view('admin.notifications.create', [
            'users'      => User::where('is_active', true)->get(['user_id', 'first_name', 'last_name'])->pluck('name', 'user_id'),
            'roles'      => Role::orderBy('role_name')->get(),
            'channels'   => ['email', 'sms', 'push', 'in-app'],
            'severities' => ['low', 'medium', 'high', 'critical'],
        ]);
    }

    public function store(StoreNotificationRequest $request)
    {
        $validated = $request->validated();

        try {
            $recipients = match ($validated['recipient_type']) {
                'user' => [User::find($validated['user_id'])],
                'role' => User::where('role_id', $validated['role_id'])->get(),
                default => User::all(),
            };

            foreach ($recipients as $user) {
                if (!$user) continue;
                Notification::create([
                    'sent_by' => $user->user_id,
                    'title'   => $validated['title'],
                    'message' => $validated['message'],
                    'channel' => $validated['notification_channel'],
                    'status'  => 'pending',
                ]);
            }

            return redirect()->route('admin.dashboard')
                ->with('success', count($recipients) . ' notification(s) created successfully');
        } catch (\Exception $e) {
            report($e);
            return back()->with('error', 'Unable to create the notification. Please try again.');
        }
    }

    public function retry(Notification $notification)
    {
        try {
            $notification->update(['status' => 'pending']);
            return back()->with('success', 'Notification queued for retry');
        } catch (\Exception $e) {
            report($e);
            return back()->with('error', 'Unable to retry the notification. Please try again.');
        }
    }

    public function destroy(Notification $notification)
    {
        abort_unless(auth()->user()?->isCaptain() || auth()->user()?->isSuperAdmin(), 403, 'You do not have permission to delete notifications.');

        try {
            $notification->delete();
            return back()->with('success', 'Notification deleted');
        } catch (\Exception $e) {
            report($e);
            return back()->with('error', 'Unable to delete the notification. Please try again.');
        }
    }

    public function sendTest(Request $request)
    {
        $validated = $request->validate([
            'user_id' => 'required|exists:users,user_id',
            'channel' => 'required|in:email,sms,push,in-app',
        ]);

        try {
            Notification::create([
                'sent_by' => $validated['user_id'],
                'title'   => 'Test Notification',
                'message' => 'This is a test notification from the system.',
                'channel' => $validated['channel'],
                'status'  => 'pending',
            ]);

            return back()->with('success', 'Test notification sent to user');
        } catch (\Exception $e) {
            report($e);
            return back()->with('error', 'Unable to send the test notification. Please try again.');
        }
    }
}
