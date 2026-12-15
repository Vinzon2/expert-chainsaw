# Fix Guide: Comment Mentions SQL Error & Notification Deep-Link Navigation

## Root Causes Found

### 1. Comment Mentions Failing & Not Sending Notifications
- **MySQL Error (`storage/logs/laravel.log`):**
  ```text
  SQLSTATE[42S22]: Column not found: 1054 Unknown column 'name' in 'field list'
  ```
- **Culprit:** `app/Domains/Notifications/Services/CommentMentionNotificationService.php` (line 52) runs:
  ```php
  ->get(['user_id', 'first_name', 'last_name', 'name']);
  ```
  Because the redundant `users.name` column was dropped during `shared_db` normalization (only `first_name` and `last_name` exist, with a virtual `$user->name` Eloquent accessor), this query throws a `500` error before reaching `UserNotification::create(...)` on line 93. As a result, the comment fails to notify mentioned users and nothing appears in their notification bell.

### 2. Clicking a User Notification Does Not Open the Intended Item/Page
1. **Missing `?open=<id>` in `data.link`:** `CreateCenterIssueReportAction`, `UpdateCenterIssueReportStatusAction`, `CreateResourceRequestAction`, and `UpdateResourceRequestStatusAction` store generic links (`/center-issue-reports`, `/resource-requests`) without `?open=<id>`.
2. **`NotificationBell.jsx` routes to plain `data.link`:** Even when `data.report_id` or `data.request_id` is present on older notifications, `NotificationBell.jsx` navigates directly to `data.link` without appending `?open=<id>`.
3. **Filtered list miss on `?open=<id>`:** `CenterIssueReports.jsx` and `ResourceRequests.jsx` only search `displayedReports` / `displayedRequests`, missing items filtered out by the active event/status/tab.
4. **Hardcoded badge label:** `NotificationBell.jsx` renders `"Open center dashboard"` whenever `data.center_id` is present — including on issue report and resource request notifications.
5. **Unlinked unassignment alert:** `AssignCenterAction` (`center_unassignment`) has no `link` or `center_id`, so clicking it does nothing.

---

## Backend Fixes (`EvaTrack`)

### 1. `app/Domains/Notifications/Services/CommentMentionNotificationService.php` (Line 52)
Remove `'name'` from the `->get([...])` column list:

```php
        $recipients = User::query()
            ->whereIn('user_id', $uniqueIds)
            ->whereIn('role_id', [
                User::ROLE_SUPER_ADMIN_ID,
                User::ROLE_EVAC_ADMIN_ID,
                User::ROLE_EVAC_PERSONNEL_ID,
            ])
            ->where(function ($query) {
                $query->where('is_active', 1)->orWhereNull('is_active');
            })
            ->whereNull('deleted_at')
            ->get(['user_id', 'first_name', 'last_name', 'email']);
```

---

### 2. `app/Domains/CenterIssueReports/Actions/CreateCenterIssueReportAction.php` (Line 93)
Include `?open=` in `data['link']`:

```php
                'link'         => '/center-issue-reports?open=' . urlencode((string) $report->report_id),
```

---

### 3. `app/Domains/CenterIssueReports/Actions/UpdateCenterIssueReportStatusAction.php` (Line 73)
Include `?open=` in `data['link']`:

```php
                'link'         => '/center-issue-reports?open=' . urlencode((string) $report->report_id),
```

---

### 4. `app/Domains/ResourceRequests/Actions/CreateResourceRequestAction.php` (Line 80)
Include `?open=` in `data['link']`:

```php
                'link'         => '/resource-requests?open=' . urlencode((string) $requestRecord->request_id),
```

---

### 5. `app/Domains/ResourceRequests/Actions/UpdateResourceRequestStatusAction.php` (Line 66)
Include `?open=` in `data['link']`:

```php
                'link'         => '/resource-requests?open=' . urlencode((string) $requestRecord->request_id),
```

---

### 6. `app/Domains/Authentication/Actions/AssignCenterAction.php` (Lines 119–123 & 162–164)
Add explicit `'link'` values for both assignment and unassignment notifications:

```php
// Assignment (around line 119)
                    'data'    => [
                        'center_id'   => $newCenterId,
                        'center_name' => $centerName,
                        'assigned_by' => $adminName,
                        'link'        => '/evacuation-centers/' . urlencode((string) $newCenterId),
                    ],
```

```php
// Unassignment (around line 162)
                    'data'    => [
                        'assigned_by' => $adminName,
                        'link'        => '/profile',
                    ],
```

---

## Frontend Fixes (`EvaTrackFrontEnd`)

### 7. `src/components/notifications/NotificationBell.jsx` (Lines 108–124 & 281–287)
Replace `handleNotificationClick` (lines 108–124) with a context-aware target resolver so both new and existing DB notifications deep-link directly to their target item:

```jsx
    const resolveNotificationTarget = (notif) => {
        const data = notif?.data || {};
        const rawLink = typeof data.link === 'string' ? data.link.trim() : '';

        // Ensure issue & request notifications always deep-link with ?open=<id>
        if (data.report_id) {
            const label = notif.type === 'comment_mention' ? 'View mentioned comment' : 'View issue report';
            if (rawLink && rawLink.includes('open=')) return { url: rawLink, label };
            return {
                url: `/center-issue-reports?open=${encodeURIComponent(data.report_id)}`,
                label,
            };
        }

        if (data.request_id) {
            const label = notif.type === 'comment_mention' ? 'View mentioned comment' : 'View resource request';
            if (rawLink && rawLink.includes('open=')) return { url: rawLink, label };
            return {
                url: `/resource-requests?open=${encodeURIComponent(data.request_id)}`,
                label,
            };
        }

        if (rawLink) {
            return { url: rawLink, label: data.center_id ? 'Open center dashboard' : 'View details' };
        }

        if (data.center_id) {
            return { url: `/evacuation-centers/${encodeURIComponent(data.center_id)}`, label: 'Open center dashboard' };
        }

        if (notif.type === 'center_unassignment') {
            return { url: '/profile', label: 'View profile' };
        }

        return null;
    };

    // Handle notification click
    const handleNotificationClick = async (notif) => {
        if (!notif.read_at) {
            await markAsRead(notif.id);
        }

        setIsOpen(false);
        const target = resolveNotificationTarget(notif);
        if (target?.url) {
            navigate(target.url);
        }
    };
```

Replace the hardcoded `"Open center dashboard"` badge (lines 281–287) with:

```jsx
                                            {/* Context-aware action link label */}
                                            {(() => {
                                                const target = resolveNotificationTarget(notif);
                                                if (!target) return null;
                                                return (
                                                    <div className="mt-2 inline-flex items-center gap-1 text-[11px] font-semibold text-blue-600 dark:text-blue-400 hover:underline">
                                                        <span>{target.label}</span>
                                                        <ChevronRight size={12} />
                                                    </div>
                                                );
                                            })()}
```

---

### 8. `src/pages/CenterIssueReports.jsx` (Lines 27–72)
1. Destructure `reports` from `useCenterIssueReports()` (around line 28):
```jsx
  const {
    reports,
    centers,
    ...
```
2. Update the `?open=` `useEffect` (lines 62–72) to search the full unfiltered `reports` list (falling back to `displayedReports`):
```jsx
  // Deep-link support: open specific issue modal/drawer even if filtered out of current tab/event
  useEffect(() => {
    const openId = searchParams.get('open');
    const sourceList = reports?.length > 0 ? reports : displayedReports;
    if (!openId || sourceList.length === 0) return;

    const match = sourceList.find((r) => String(r.report_id) === String(openId));
    if (match) {
      setViewingReport(match);
      const next = new URLSearchParams(searchParams);
      next.delete('open');
      setSearchParams(next, { replace: true });
    }
  }, [searchParams, reports, displayedReports, setViewingReport, setSearchParams]);
```

---

### 9. `src/pages/ResourceRequests.jsx` (Lines 94–104)
`requests` is already destructured on line 24 — update the `?open=` `useEffect` (lines 94–104):

```jsx
  // Deep-link support: open specific request modal/drawer even if filtered out of current tab/event
  useEffect(() => {
    const openId = searchParams.get('open');
    const sourceList = requests?.length > 0 ? requests : displayedRequests;
    if (!openId || sourceList.length === 0) return;

    const match = sourceList.find((r) => String(r.request_id) === String(openId));
    if (match) {
      setViewingRequest(match);
      const next = new URLSearchParams(searchParams);
      next.delete('open');
      setSearchParams(next, { replace: true });
    }
  }, [searchParams, requests, displayedRequests, setViewingRequest, setSearchParams]);
```
