# EvaTrack Assigned Modules — End-to-End Walkthrough

This guide explains **how your 4 assigned modules work from Frontend → Backend → Database (Eloquent & SQL)** in plain, defense-ready language using the actual code in `EvaTrack` and `EvaTrackFrontEnd`.

> [!TIP]
> **How to explain the overall architecture in 1 sentence:**
> EvaTrack uses a **React (Vite) frontend** calling a **Laravel REST API (Domain-Driven Architecture: Controller → Service/Action → Repository/Calculator)** backed by the shared **MySQL 8 (`shared_db` / `mysql_v2`)** database.

---

## 1. Analytics Module

### How It Works (Plain English)
Instead of relying on stale pre-computed numbers, EvaTrack computes **live analytics on demand** from `shared_db`.
1. When you open the **Reports & Analytics** page, React loads the list of disaster events and centers, defaults to the active disaster event, and calls `GET /api/analytics/dashboard`.
2. On the backend, `AnalyticsController` checks the logged-in user's role:
   - **Evacuation Personnel** are automatically locked to their `assigned_center_id`.
   - **Evacuation Admin / Super Admin** can view all centers or pick a specific center.
3. `LiveAnalyticsService` acts as a facade/orchestrator and delegates to **4 specialized calculators**:
   - `EvacuationMetricsCalculator` (KPI cards, hourly intake trend chart, status breakdown, center utilization)
   - `DemographicMetricsCalculator` (age groups, gender, vulnerable groups)
   - `OperationsMetricsCalculator` (resource request counts + top requested items, center issue counts)
   - `BroadcastMetricsCalculator` (SMS vs. Push delivery rates, acknowledged count)
4. Smart **Event-Aware Filtering** (`AnalyticsQueryScope`):
   - If the selected event is **Active** (`ended_at IS NULL`), KPIs count only **currently evacuated** households (`household_status_id = 4`).
   - If the selected event is **Ended** (historical) or **`all`**, KPIs include both **Evacuated (4)** and **Checked Out (6)** so historical reports never drop to 0 after an event closes!

```mermaid
flowchart LR
    UI["Analytics.jsx (React)"] -->|"GET /api/analytics/dashboard"| Ctrl["AnalyticsController::dashboard"]
    Ctrl --> Svc["LiveAnalyticsService"]
    Svc --> C1["EvacuationMetricsCalculator"]
    Svc --> C2["DemographicMetricsCalculator"]
    Svc --> C3["OperationsMetricsCalculator"]
    Svc --> C4["BroadcastMetricsCalculator"]
    C1 & C2 & C3 & C4 --> DB[("shared_db (MySQL)")]
```

---

### Frontend Code ([Analytics.jsx](file:///c:/CAPSTONE/EvaTrackFrontEnd/src/pages/Analytics.jsx#L117-L156))
Uses a **30-second module-level cache** (`analyticsCache`) so navigating away and returning doesn't re-hit the API unnecessarily, and re-fetches whenever `selectedEventId`, `selectedCenterId`, or `range` (`24h`, `3d`, `7d`, `all`) changes:

```javascript
const fetchAnalytics = async (isRefresh = false, forceLoading = false) => {
    let queryParams = `event_id=${encodeURIComponent(selectedEventId || "all")}`;
    if (selectedCenterId && selectedCenterId !== "all") {
        queryParams += `&center_id=${encodeURIComponent(selectedCenterId)}`;
    }
    if (range) {
        queryParams += `&range=${encodeURIComponent(range)}`;
    }

    const res = await API.get(`/api/analytics/dashboard?${queryParams}`);
    if (res.data && res.data.success) {
        setAnalytics(res.data.data);
        analyticsCache = { data: res.data.data, selectedEventId, selectedCenterId, range };
        analyticsCacheTime = Date.now();
    }
};
```

The returned `analytics` object feeds modular UI widgets: `AnalyticsKPIs`, `EvacuationTrendsChart`, `DemographicPanel`, `CenterPerformance`, `ResourceRequestsAnalytics`, `CenterIssuesAnalytics`, and `BroadcastAnalytics`.

---

### Backend Code ([AnalyticsController.php](file:///c:/CAPSTONE/EvaTrack/app/Domains/Analytics/Controllers/AnalyticsController.php#L40-L67) & [LiveAnalyticsService.php](file:///c:/CAPSTONE/EvaTrack/app/Domains/Analytics/Services/LiveAnalyticsService.php#L43-L59))

```php
// AnalyticsController::dashboard()
$eventId = $request->query('event_id', 'all');
$user = Auth::user();

// Role-based scoping: personnel are locked to their assigned center
if ($user->isEvacPersonnel() && $user->assigned_center_id) {
    $centerId = $user->assigned_center_id;
} else {
    $centerId = $request->query('center_id') === 'all' ? null : $request->query('center_id');
}

[$startDate, $endDate] = AnalyticsDateRange::fromRequest($request);
$data = $this->analyticsService->getDashboardAnalytics($eventId, $centerId, $startDate, $endDate);
```

```php
// LiveAnalyticsService::getDashboardAnalytics()
return [
    'summary'             => $this->evacuations->getSummaryKPIs($eventId, $centerId, $startDate, $endDate),
    'evacuation_trends'   => $this->evacuations->getEvacuationTrends($eventId, $centerId, $startDate, $endDate),
    'status_distribution' => $this->evacuations->getStatusDistribution($eventId, $centerId, $startDate, $endDate),
    'demographics'        => $this->demographics->getDemographics($eventId, $centerId, $startDate, $endDate),
    'center_performance'  => $this->evacuations->getCenterPerformance($eventId, $centerId, $startDate, $endDate),
    'resource_requests'   => $this->operations->getResourceRequestMetrics($eventId, $centerId, $startDate, $endDate),
    'center_issues'       => $this->operations->getCenterIssueMetrics($eventId, $centerId, $startDate, $endDate),
    'broadcasts'          => $this->broadcasts->getBroadcastMetrics($eventId, $centerId, $startDate, $endDate),
];
```

---

### Key Eloquent & Equivalent SQL Operations

1. **Hourly Evacuation Intake Trends** ([EvacuationMetricsCalculator.php](file:///c:/CAPSTONE/EvaTrack/app/Domains/Analytics/Calculators/EvacuationMetricsCalculator.php#L52-L67))
   - **Eloquent:**
     ```php
     $hourBucketExpr = "DATE_FORMAT(COALESCE(verified_at, updated_at, created_at), '%Y-%m-%d %H:00:00')";
     EvacuationRecord::select(
         DB::raw("{$hourBucketExpr} as hour_bucket"),
         DB::raw('COUNT(*) as households'),
         DB::raw('SUM(evacuated_count) as individuals')
     )->where('event_id', $eventId)
      ->groupBy(DB::raw($hourBucketExpr))
      ->orderBy('hour_bucket')
      ->get();
     ```
   - **SQL Executed:**
     ```sql
     SELECT DATE_FORMAT(COALESCE(verified_at, updated_at, created_at), '%Y-%m-%d %H:00:00') AS hour_bucket,
            COUNT(*) AS households,
            SUM(evacuated_count) AS individuals
     FROM evacuation_records
     WHERE event_id = ? AND COALESCE(verified_at, updated_at, created_at) IS NOT NULL
     GROUP BY DATE_FORMAT(COALESCE(verified_at, updated_at, created_at), '%Y-%m-%d %H:00:00')
     ORDER BY hour_bucket ASC;
     ```

2. **Center Performance & Occupancy Utilization** ([EvacuationMetricsCalculator.php](file:///c:/CAPSTONE/EvaTrack/app/Domains/Analytics/Calculators/EvacuationMetricsCalculator.php#L113-L146))
   - **Eloquent:**
     ```php
     EvacuationRecord::select(
         'center_id',
         DB::raw('COUNT(DISTINCT household_id) as household_count'),
         DB::raw('SUM(evacuated_count) as individual_count')
     )->where('household_status_id', HouseholdStatus::EVACUATED)
      ->groupBy('center_id')
      ->get();
     ```
   - Then calculates `utilization_pct = round((occupancy / capacity) * 100, 1)` and classifies centers as `critical` (≥90%), `warning` (≥70%), or `normal` (<70%).

3. **Demographics & Vulnerable Groups** ([DemographicMetricsCalculator.php](file:///c:/CAPSTONE/EvaTrack/app/Domains/Analytics/Calculators/DemographicMetricsCalculator.php#L28-L89))
   - **Eloquent Eager Loading** (avoids N+1 queries by joining `evacuated_members` → `household_members` → `genders` + `member_vulnerable_groups` → `vulnerable_groups`):
     ```php
     EvacuatedMember::with(['member.gender', 'member.vulnerableGroupDetails'])
         ->whereIn('evacuation_id', $evacuationIds)
         ->get();
     ```
   - Age is computed dynamically from `birth_date` (`Carbon::parse($member->birth_date)->age`): **Children (0–12)**, **Youth (13–17)**, **Adults (18–59)**, **Elderly (60+)**.

4. **Top Requested Resources** ([OperationsMetricsCalculator.php](file:///c:/CAPSTONE/EvaTrack/app/Domains/Analytics/Calculators/OperationsMetricsCalculator.php#L43-L55))
   - Uses a `LEFT JOIN` with `resource_request_types` + `CASE WHEN` so custom `"Other"` items display their `item_name`, grouped and limited to Top 5 (`ORDER BY count DESC LIMIT 5`).

---

## 2. Export Module (BDRRMC Situation Reports, PDF, CSV & SafeTrack Integration)

### How It Works (Plain English)
The Export module lets staff generate **official BDRRMC Evacuation Operations Reports** in **PDF** or **CSV** (and **JSON** for SafeTrack's cross-system API).
1. Clicking **Export Reports** in `AnalyticsHeader` opens `BdrrmcReportModal`.
2. On open, the modal calls `GET /api/analytics/export/options` to dynamically populate dropdowns (disaster events, evacuation centers, sitios, and the 7 report sections I–VII).
3. The user chooses the **Event**, **Center Scope**, **Sitio Scope**, checks 1–7 **Included Findings**, picks **PDF or CSV**, and optionally enters a **Report Reference No.**
4. React calls `GET /api/analytics/export/situation-report` with `responseType: "blob"` so Axios receives raw binary bytes instead of trying to parse JSON.
5. On the backend:
   - `AnalyticsExportController` authorizes the role (`super_admin`, `evac_admin`, `evac_personnel`).
   - `AnalyticsExportService` queries all selected tables (evacuation operations, centers & units, demographics, DROMIC master list, resource requests, center issues, broadcasts) and wraps the result into an `ExportReportPayload` DTO.
   - `ExportResponseRenderer` formats the payload into:
     - **PDF** via **DomPDF** (`Barryvdh\DomPDF\Facade\Pdf`) rendering Blade template `resources/views/exports/bdrrmc-situation-report.blade.php` on A4 Landscape with official Barangay Mambaling BDRRMC header and RA 10173 Data Privacy footer.
     - **CSV** via Laravel `response()->streamDownload()` using PHP `fputcsv()` with a **UTF-8 BOM (`\xEF\xBB\xBF`)** so Microsoft Excel displays Filipino characters cleanly without garbled text.
6. Back in React, `window.URL.createObjectURL(new Blob([res.data]))` triggers an instant browser file download using the server's `Content-Disposition` filename.

```mermaid
flowchart LR
    Modal["BdrrmcReportModal.jsx"] -->|"GET /api/analytics/export/options"| Opt["Load Events / Centers / Sitios"]
    Modal -->|"GET /api/analytics/export/situation-report (blob)"| Ctrl["AnalyticsExportController"]
    Ctrl --> Svc["AnalyticsExportService"]
    Svc -->|"Builds ExportReportPayload DTO"| Ren["ExportResponseRenderer"]
    Ren -->|"format=pdf"| PDF["DomPDF (Blade → PDF Download)"]
    Ren -->|"format=csv"| CSV["streamDownload + fputcsv (UTF-8 BOM)"]
    Ren -->|"format=json (SafeTrack API)"| JSON["Structured JSON Response"]
```

---

### Frontend Code ([BdrrmcReportModal.jsx](file:///c:/CAPSTONE/EvaTrackFrontEnd/src/components/analytics/BdrrmcReportModal.jsx#L102-L128) & [exportAnalyticsData.ts](file:///c:/CAPSTONE/EvaTrackFrontEnd/src/api/evacuationRecords/exportAnalyticsData.ts#L60-L98))

```typescript
// exportAnalyticsData.ts — requesting binary PDF/CSV and triggering browser download
export const exportSituationReport = async (params: SituationReportRequest): Promise<void> => {
  const format = params.format === "csv" ? "csv" : "pdf";
  const mimeType = format === "pdf" ? "application/pdf" : "text/csv;charset=utf-8";

  const res = await API.get("/api/analytics/export/situation-report", {
    params: {
      event_id: params.event_id,
      center_id: params.center_id || "all",
      sitio_id: params.sitio_id || "all",
      sections: params.sections.join(","), // e.g., "overview,centers,demographics,dromic"
      format,
      partner_reference: params.partner_reference?.trim() || undefined,
    },
    responseType: "blob", // Critical: treat response as raw binary file
  });

  // Extract filename from server header Content-Disposition
  const match = res.headers["content-disposition"]?.match(/filename="?([^";\n]+)"?/);
  const fileName = match?.[1] || `BDRRMC_Evacuation_Report.${format}`;

  // Create temporary download URL and auto-click invisible <a> link
  const url = window.URL.createObjectURL(new Blob([res.data], { type: mimeType }));
  const link = document.createElement("a");
  link.href = url;
  link.setAttribute("download", fileName);
  document.body.appendChild(link);
  link.click();
  link.remove();
  window.URL.revokeObjectURL(url); // Free browser memory
};
```

---

### Backend Code ([ExportResponseRenderer.php](file:///c:/CAPSTONE/EvaTrack/app/Domains/Analytics/Support/ExportResponseRenderer.php#L19-L81))

```php
// ExportResponseRenderer::respond() — single renderer handles CSV, PDF, and JSON
public function respond(Request $request, ExportReportPayload $payload): Response
{
    $format = strtolower((string) $request->input('format', 'csv'));

    if ($format === 'pdf')  return $this->toPdfDownload($payload);
    if ($format === 'json') return $this->toJsonResponse($payload);

    return $this->toCsvDownload($payload);
}

// Streaming CSV download (memory-efficient, Excel UTF-8 BOM safe)
public function toCsvDownload(ExportReportPayload $payload): StreamedResponse
{
    return response()->streamDownload(function () use ($payload) {
        $handle = fopen('php://output', 'w');
        fwrite($handle, "\xEF\xBB\xBF"); // UTF-8 BOM for Excel
        fputcsv($handle, $payload->headers);
        foreach ($payload->rows as $row) {
            fputcsv($handle, array_map(fn ($v) => is_bool($v) ? ($v ? 'Yes' : 'No') : ($v ?? ''), $row));
        }
        fclose($handle);
    }, $payload->filePrefix . '_' . now()->format('Y-m-d') . '.csv', [
        'Content-Type' => 'text/csv; charset=UTF-8',
    ]);
}

// DomPDF rendering from Blade view
public function toPdfDownload(ExportReportPayload $payload): Response
{
    $pdf = Pdf::loadView($payload->pdfView, $this->normalizePdfMeta($payload->pdfData))
        ->setPaper('a4', 'landscape')
        ->setOption('isRemoteEnabled', true);

    return $pdf->download($payload->filePrefix . '_' . now()->format('Y-m-d') . '.pdf');
}
```

### Eloquent & SQL Operations Used in Exports
- **Dynamic Options (`getReportOptions`)**: Queries `disaster_events` (`WITH primaryType, severity`), `evacuation_centers`, and `sitios` (`ORDER BY sitio_name`).
- **Consolidated BDRRMC Report (`buildExternalGeneralReport`)**: Combines:
  - `EvacuationMetricsCalculator` + `DemographicMetricsCalculator` queries (`evacuation_records`, `evacuated_members`, `household_members`, `vulnerable_groups`)
  - `EvacuationRecord::with(['household.address.sitio', 'center', 'event', 'unitAllocation.unit', 'verifier'])` filtered by `event_id`, `center_id`, and optionally `whereHas('household.address', fn($q) => $q->where('sitio_id', $sitioId))`
  - `AccommodationUnit::with(['center', 'type'])` + active allocations count (`unit_allocations`)
  - `ResourceRequest::with(['center', 'type', 'status', 'requester'])`
  - `CenterIssueReport::with(['center', 'category', 'status', 'reporter'])`
  - `Notification::with(['center', 'event'])->withCount(['recipients', 'logs'])`

---

## 3. Household Verification Module (QR Scan, Manual Verify, Walk-In & Check-Out)

### How It Works (Plain English)
This module manages the physical admission (**check-in**) and release (**check-out**) of evacuee families at an evacuation center through **3 intake paths**:

1. **QR Code Scan (`method = 'qr'`)**:
   - Personnel opens `QrScannerModal` (camera scanner via `QRScanner.jsx`), which decodes the household's QR payload (JSON or plain `HH-YYYY-XXXX` / `NHH-YYYY-XXXXXX` ID).
   - Frontend looks up the household via `GET /api/households/search`, opens `AdmissionModal` with checkboxes for every member not yet evacuated, and lets staff optionally select a room/tent (`unit_id`).
   - Submitting calls `POST /api/evacuations/process-scan` → `ScanQREvacuationAction`.
2. **Manual Registry Verification (`method = 'manual'`)**:
   - If the family lost/forgot their QR code, staff searches by household name, ID, or member name (`RegistrySearch.jsx`), clicks **Verify**, selects arriving members in `AdmissionModal`, and submits `POST /api/evacuations/verify-manual` → `VerifyManualEvacuationAction`.
3. **Provisional Walk-In Registration (`NHH-` prefix)**:
   - If a family isn't in SafeTrack's census yet, staff enters their members in `ManualEntry.jsx` (with **auto-save draft** + **discard confirmation guard**!).
   - On confirm, frontend first calls `POST /api/households` (creating an `NHH-YYYY-XXXXXX` household + `NHM-...` members in `shared_db`), then immediately calls `POST /api/evacuations/verify-manual` to admit them in one seamless flow.
4. **Safety & Integrity Guarantees inside a Database Transaction (`DB::transaction`)**:
   - **No active event check:** Blocks admission if no active `disaster_events` row (`ended_at IS NULL`) exists.
   - **Disabled center check:** `EvacuationController::resolveUserCenterId()` returns `422` if the center status is `inactive`.
   - **Double-evacuation prevention:** Checks `evacuated_members` joined with active `evacuation_records` so a member **cannot be admitted to two centers at once** (`MembersAlreadyEvacuatedException`).
   - **Partial / Staggered Family Arrival:** If half a family arrives first and the remaining members arrive later at the same center, EvaTrack **appends** the new members to the existing `evacuation_records` row and updates `evacuated_count` instead of creating duplicate admission rows!
5. **Check-Out (`CheckoutEvacuationAction`)**:
   - Updates `evacuation_records.household_status_id` from `4` (`evacuated`) → `6` (`returned` / checked out), deletes their `unit_allocations` row to free the room/tent, and invalidates the center occupancy cache.

```mermaid
flowchart TD
    A["VerifyHousehold.jsx + useVerifyHousehold.ts"]
    A --> B["1. QR Scan"]
    A --> C["2. Registry Search (Manual)"]
    A --> D["3. Walk-In Registration"]
    D -->|"POST /api/households (NHH-...)"| HDB[("households + household_members")]
    B --> M["AdmissionModal (Select Members + Optional Room)"]
    C --> M
    D --> M
    M -->|"QR: POST /api/evacuations/process-scan"| ActQR["ScanQREvacuationAction"]
    M -->|"Manual/Walk-In: POST /api/evacuations/verify-manual"| ActMan["VerifyManualEvacuationAction"]
    ActQR & ActMan --> Tx["DB::connection('mysql_v2')->transaction()"]
    Tx --> T1[("evacuation_records")]
    Tx --> T2[("evacuated_members")]
    Tx --> T3[("unit_allocations (if room selected)")]
```

---

### Frontend Code ([useVerifyHousehold.ts](file:///c:/CAPSTONE/EvaTrackFrontEnd/src/hooks/useVerifyHousehold.ts#L545-L575))

```typescript
// handleConfirmAdmission() — routes to QR scan or Manual/Walk-In verify endpoint
let res;
if (scannedData?.isQR) {
  res = await scanQR({
    household_id: finalHouseholdId,
    member_ids: hasMembers ? selectedMembers : undefined,
    center_id: activeCenterId,
    unit_id: selectedUnitId ? Number(selectedUnitId) : undefined,
  });
} else {
  const admitIds = finalMemberIds.length > 0
    ? finalMemberIds
    : (hasMembers ? selectedMembers : undefined);

  res = await admitHousehold({
    household_id: finalHouseholdId,
    member_ids: admitIds,
    member_count: (!admitIds || admitIds.length === 0) ? Number(memberCount) : undefined,
    center_id: activeCenterId,
    unit_id: selectedUnitId ? Number(selectedUnitId) : undefined,
  });
}
// Afterward: clears React Query + module caches (Dashboard, Households, Analytics) so counts update immediately
```

---

### Backend Code ([ScanQREvacuationAction.php](file:///c:/CAPSTONE/EvaTrack/app/Domains/Evacuations/Actions/ScanQREvacuationAction.php#L22-L113))

```php
return DB::connection('mysql_v2')->transaction(function () use ($dto) {
    // 1. Load household & check if members are already evacuated at another center
    $household = $this->householdRepository->findWithRelations($dto->householdId);
    $evacuatedCenterIds = $this->evacuationRepository->getEvacuatedCenterIdsForMembers($admitMemberIds);
    $evacuatedElsewhere = array_values(array_diff($evacuatedCenterIds, [$dto->centerId]));
    if (!empty($evacuatedElsewhere)) {
        throw new MembersAlreadyEvacuatedException("Some members are already evacuated in center ID(s): ...");
    }

    // 2. Resolve active disaster event (blocks admission if no active event)
    $eventId = $this->evacuationRepository->resolveEventId($dto->eventId, $dto->centerId);
    if (!$eventId) {
        throw new \Exception('Cannot admit household: there is currently no active disaster event.');
    }

    // 3. Append to existing active admission at this center OR insert a brand-new admission
    if ($existingRecord) {
        $this->evacuationRepository->createEvacuatedMembers($existingRecord, $admitMemberIds);
        $newTotal = $existingRecord->evacuatedMembers()->whereNotNull('member_id')->count();
        $existingRecord->update(['evacuated_count' => $newTotal, 'verified_by' => $dto->userId, 'verified_at' => now()]);
        $record = $existingRecord;
    } else {
        $record = $this->evacuationRepository->createRecord([
            'household_id'        => $dto->householdId,
            'center_id'           => $dto->centerId,
            'verified_by'         => $dto->userId,
            'event_id'            => $eventId,
            'evacuated_count'     => count($admitMemberIds),
            'verified_at'         => now(),
            'method'              => 'qr', // or 'manual' in VerifyManualEvacuationAction
            'household_status_id' => HouseholdStatus::EVACUATED,
        ]);
        $this->evacuationRepository->createEvacuatedMembers($record, $admitMemberIds);
    }

    // 4. Optional room/tent assignment in the same atomic transaction
    if ($dto->unitId) {
        $unitRepo->assignHousehold($dto->unitId, $record->evacuation_id, $dto->userId);
    }

    return ['record' => ..., 'household' => ...];
});
```

---

### Key Eloquent & Equivalent SQL Operations

1. **Duplicate / Active Evacuation Check (`whereHas` nested subquery)**
   - **SQL Executed:**
     ```sql
     SELECT * FROM evacuation_records
     WHERE household_id = ? AND center_id = ? AND household_status_id = 4
       AND (event_id IS NULL OR EXISTS (
           SELECT 1 FROM disaster_events
           WHERE disaster_events.event_id = evacuation_records.event_id
             AND disaster_events.ended_at IS NULL
       ))
     ORDER BY verified_at DESC LIMIT 1;
     ```
2. **Bulk Insert Checked-In Members** ([EloquentEvacuationRepository.php](file:///c:/CAPSTONE/EvaTrack/app/Domains/Evacuations/Repositories/EloquentEvacuationRepository.php#L106-L127))
   - Filters out already-inserted `member_id`s, then executes a single bulk insert:
     ```sql
     INSERT INTO evacuated_members (evacuation_id, member_id, verified_at)
     VALUES (?, ?, NOW()), (?, ?, NOW()), ...;
     ```
3. **Check-Out Transaction** ([CheckoutEvacuationAction.php](file:///c:/CAPSTONE/EvaTrack/app/Domains/Evacuations/Actions/CheckoutEvacuationAction.php#L17-L35))
   - **Eloquent:**
     ```php
     $this->evacuationRepository->updateRecord($evacuationId, [
         'household_status_id' => HouseholdStatus::CHECKED_OUT,
         'checkout_at'         => Carbon::now(),
     ]);
     UnitAllocation::where('evacuation_id', $evacuationId)->delete();
     ```
   - **SQL Executed:**
     ```sql
     UPDATE evacuation_records SET household_status_id = 6, updated_at = NOW() WHERE evacuation_id = ?;
     DELETE FROM unit_allocations WHERE evacuation_id = ?;
     ```
   - Also calls `Cache::forget('all_centers_occupancy')` so center occupancy recalculates live immediately.

---

## 4. SMS & Push Notifications Module

### How It Works (Plain English)
This module lets admins broadcast **immediate, scheduled, or recurring emergency alerts** to residents via **SMS** and/or **Mobile Push Notifications**, with full per-household delivery logging and acknowledgment tracking.

1. **Compose & Target (`CreateAlertForm.jsx`)**:
   - Admin types the alert message, optionally attaches live **Evacuation Center Status** info, chooses target audience (`all`, `not_evacuated`, `evacuated`, or specific evacuation center(s)), selects channels (`sms`, `push`, or `both`), and optionally configures a **future `scheduled_at`** or **recurring schedule** (`hourly`, `daily`, `weekly`, or `custom` interval with `recurrence_end_at`).
   - Protected by `useAutoSaveForm` + `useFormExitGuard` (discard-changes modal).
2. **Dispatch & Recipient Resolution (`NotificationController::send` → `NotificationService::dispatch`)**:
   - Auto-resolves the active `disaster_events.event_id`.
   - Resolves the list of target `household_id`s from `households` using Eloquent `whereHas('currentEvacuation')` / `whereDoesntHave('currentEvacuation')`.
   - Inside a **DB Transaction**, inserts the parent row into `notifications` and bulk-inserts all targeted households into `notification_recipients`.
3. **Immediate vs. Scheduled / Recurring Execution**:
   - **If Scheduled:** Dispatches Laravel queued job `SendScheduledNotification::dispatch($notifId)->delay($sendAt)` into the `jobs` table. When the queue worker runs at `$sendAt`, `SendScheduledNotification::handle()` **re-resolves recipients dynamically** (so any households that evacuated after scheduling are included!) and sends the alert.
   - **If Recurring:** After each send, computes `$nextRun` (`+1 hour`, `+1 day`, `+1 week`, or `+N minutes`), updates `status = 'scheduled'` and `scheduled_at = $nextRun`, and chains another delayed `SendScheduledNotification` job until `recurrence_end_at` is reached (when it marks `status = 'completed'`).
4. **Channel Adapters (Dependency Inversion via Interfaces)**:
   - `NotificationService` depends on `SmsGatewayInterface` and `PushGatewayInterface`, making gateways swappable without touching business logic:
     - **SMS (`SmsGateService`)**: Normalizes phone numbers to E.164 (`+639...`) and sends `POST` with Basic Auth to Android SMS Gateway (`sms-gate.app` Cloud or Local APK). Logs 1 row per household into `notification_logs` with `channel_id = 1`, `status_id = 1 (sent) / 2 (failed)`, and `external_message_id`.
     - **Push (`OneSignalService`)**: Queries `device_tokens` for all target `household_id`s, batches their `player_id`s into a single `POST https://onesignal.com/api/v1/notifications` call, and logs 1 row per household into `notification_logs` with `channel_id = 2`.

```mermaid
flowchart LR
    UI["CreateAlertForm.jsx"] -->|"POST /api/notifications"| Ctrl["NotificationController::send"]
    Ctrl --> Svc["NotificationService::dispatch"]
    Svc -->|"Transaction"| DB1[("notifications + notification_recipients")]
    Svc -->|"Scheduled / Recurring"| Job["SendScheduledNotification (Laravel Queue)"]
    Job --> Svc
    Svc -->|"SMS Channel"| SMS["SmsGateService (POST sms-gate.app)"]
    Svc -->|"Push Channel"| Push["OneSignalService (POST onesignal.com)"]
    SMS & Push --> DB2[("notification_logs (sent/failed + external_message_id)")]
```

---

### Frontend Code ([CreateAlertForm.jsx](file:///c:/CAPSTONE/EvaTrackFrontEnd/src/components/alerts/CreateAlertForm.jsx#L249-L295))

```javascript
const channelVal =
    channels.sms && !channels.push ? 'sms'
  : !channels.sms && channels.push ? 'push'
  : 'both';

const finalMessage = composeAlertPayloadMessage(form.message, includeCenterStatus, chosenCenters);

// Supports sending to multiple selected target groups/centers in parallel
const promises = selectedTargets.map((target) => {
    const payload = {
        message: finalMessage,
        channel: channelVal,
        target_filter: target.type === 'not_evacuated' ? 'not_evacuated' : 'all',
        evacuation_center_id: target.type === 'center' ? target.id : undefined,
        ...(isScheduled && form.scheduled_at ? { scheduled_at: form.scheduled_at } : {}),
        ...(form.is_recurring ? {
            is_recurring: true,
            recurrence_type: form.recurrence_type,
            recurrence_end_at: form.recurrence_end_at,
        } : {}),
    };
    return sendAlert(payload); // POST /api/notifications
});
await Promise.all(promises);
```

---

### Backend Code ([NotificationService.php](file:///c:/CAPSTONE/EvaTrack/app/Domains/Notifications/Services/NotificationService.php#L140-L181) & [L307-L379](file:///c:/CAPSTONE/EvaTrack/app/Domains/Notifications/Services/NotificationService.php#L307-L379))

```php
// 1. Atomic insert of broadcast + all recipient receipts
$notification = DB::connection('mysql_v2')->transaction(function () use ($payload, $householdIds, ...) {
    $notification = Notification::create([
        'message'              => $payload['message'],
        'sent_by'              => $payload['sent_by'],
        'evacuation_event_id'  => $payload['evacuation_event_id'] ?? null,
        'evacuation_center_id' => $payload['evacuation_center_id'] ?? null,
        'scheduled_at'         => $payload['scheduled_at'] ?? null,
        'channel'              => $channel,
        'status'               => $status, // 'scheduled' or 'pending'
        'target_filter'        => $payload['target_filter'] ?? 'all',
        'is_recurring'         => $isRecurring,
        'recurrence_type_id'   => $recurrenceTypeId,
        'recurrence_end_at'    => $payload['recurrence_end_at'] ?? null,
        'feed_payload_json'    => $feedPayload,
    ]);

    $rows = array_map(fn ($hid) => [
        'notification_id' => $notification->notif_id,
        'household_id'    => $hid,
        'acknowledged_at' => null,
    ], $householdIds);

    if (!empty($rows)) {
        NotificationRecipient::insert($rows);
    }

    return $notification;
});

// 2. If future scheduled -> delay job; otherwise send immediately
if ($isScheduled) {
    SendScheduledNotification::dispatch($notification->notif_id)->delay(now()->parse($payload['scheduled_at']));
    return $notification;
}
$this->sendToChannels($notification, $householdIds, $channels);
```

---

### Key Eloquent & Equivalent SQL Operations

1. **Audience Resolution (`resolveRecipients`)** ([NotificationService.php](file:///c:/CAPSTONE/EvaTrack/app/Domains/Notifications/Services/NotificationService.php#L232-L255))
   - **Eloquent:**
     - Specific Center: `Household::whereHas('currentEvacuation', fn($q) => $q->where('center_id', $centerId))->pluck('household_id')`
     - Not Yet Evacuated: `Household::whereDoesntHave('currentEvacuation')->pluck('household_id')`
     - Currently Evacuated: `Household::whereHas('currentEvacuation', fn($q) => $q->where('event_id', $eventId))->pluck('household_id')`
   - **SQL Executed (example: `not_evacuated`):**
     ```sql
     SELECT household_id FROM households
     WHERE deleted_at IS NULL
       AND NOT EXISTS (
           SELECT 1 FROM evacuation_records
           WHERE evacuation_records.household_id = households.household_id
             AND evacuation_records.household_status_id = 4
       );
     ```

2. **SMS Contact Lookup & Per-Household Log Insert (`dispatchSms`)**
   - **SQL Executed:**
     ```sql
     SELECT household_id, contact_number FROM households
     WHERE household_id IN (?, ?, ...) AND contact_number IS NOT NULL AND deleted_at IS NULL;

     -- After HTTP POST to sms-gate.app for each household:
     INSERT INTO notification_logs
         (notification_id, household_id, channel_id, status_id, sent_at, external_message_id)
     VALUES (?, ?, 1, 1, NOW(), ?);
     ```

3. **Push Token Lookup & Grouped Log Insert (`dispatchPush`)**
   - **SQL Executed:**
     ```sql
     SELECT household_id, player_id FROM device_tokens
     WHERE household_id IN (?, ?, ...);

     -- After batch HTTP POST to OneSignal API:
     INSERT INTO notification_logs
         (notification_id, household_id, channel_id, status_id, sent_at, external_message_id)
     VALUES (?, ?, 2, 1, NOW(), ?);
     ```

4. **Resident Acknowledgment (`NotificationController::acknowledge`)**
   - Updates `notification_recipients.acknowledged_at = NOW()` for `(notification_id, household_id)`, which directly feeds the **Broadcast Analytics** acknowledgment rate!

---

## 5. Quick Defense Cheat Sheet (Likely Panelist Questions)

| Panelist Question | Concise, Strong Answer |
| :--- | :--- |
| **"How do you prevent double counting when an event ends vs. when a new event starts?"** | `AnalyticsQueryScope` filters every query by `event_id`. For an **active** event (`ended_at IS NULL`), it counts only `household_status_id = 4` (Evacuated). For **ended** events, it counts both `4` and `6` (Checked Out) so historical reports stay intact while the new active event starts cleanly at zero. |
| **"Why does Export use `responseType: 'blob'` on React and `streamDownload` + UTF-8 BOM on Laravel?"** | Binary PDF/CSV files cannot be parsed as JSON, so Axios requests a `Blob` and triggers a download via `URL.createObjectURL`. Laravel streams CSV rows directly to `php://output` (low memory) with a UTF-8 BOM (`\xEF\xBB\xBF`) so Excel opens special characters properly, and renders official BDRRMC PDFs via DomPDF from Blade templates. |
| **"What prevents a family from checking into two evacuation centers at the same time?"** | Both `ScanQREvacuationAction` and `VerifyManualEvacuationAction` run inside a `DB::transaction()` and query `evacuated_members` joined to active `evacuation_records`. If any selected member is already evacuated at another center, it throws `MembersAlreadyEvacuatedException` and rolls back. |
| **"What happens if only half the family arrives first and the rest arrive later?"** | The action checks for an existing active `evacuation_records` row for that `(household_id, center_id)`. If found, it inserts only the newly arrived `evacuated_members` and recalculates `evacuated_count` on the same record instead of creating a duplicate admission. |
| **"Why use `SmsGatewayInterface` and `PushGatewayInterface` in Notifications?"** | Dependency Inversion (SOLID). `NotificationService` doesn't hardcode TextBee, SmsGate, or OneSignal — we can switch SMS providers via config (`SmsGateService` ↔ `TextBeeService`) without changing any controller, job, or database logic. |
| **"How do recurring alerts handle newly evacuated families?"** | Every time `SendScheduledNotification` fires, it re-runs `resolveRecipients()` against the live `households` and `evacuation_records` tables before dispatching, inserts any new `notification_recipients`, and chains the next delayed job until `recurrence_end_at`. |
