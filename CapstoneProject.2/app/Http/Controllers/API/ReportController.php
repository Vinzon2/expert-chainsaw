<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Http\Controllers\API\Traits\SubsystemReportQueryTrait;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\Log;

class ReportController extends Controller
{
    use SubsystemReportQueryTrait;

    private const HANDSHAKE_HEADER = 'X-Handshake-Key';

    public function evacuation(Request $request): JsonResponse
    {
        if ($err = $this->verifyHandshake($request)) return $err;
        $request->validate([
            'status'    => 'nullable|string|max:50',
            'date_from' => 'nullable|date',
            'date_to'   => 'nullable|date|after_or_equal:date_from',
        ]);

        try {
            if (!Schema::hasTable('evacuation_records')) return $this->emptySuccess();

            $records = $this->queryEvacuationRecords($request)->get();
            $data = $records->map(fn($r) => [
                'id'         => $r->record_id ?? $r->id ?? null,
                'status'     => $r->status ?? null,
                'entry_date' => $r->entry_date ?? null,
                'exit_date'  => $r->exit_date ?? null,
                'event_name' => $r->event_name ?? null,
                'center_name'=> $r->center_name ?? null,
                'household'  => [
                    'id'       => $r->household_id ?? null,
                    'name'     => $r->household_name ?? null,
                    'sitio'    => $r->purok_sitio ?? null,
                    'barangay' => $r->barangay_name ?? null,
                ],
            ]);

            return response()->json(['status' => 'success', 'data' => $data]);
        } catch (\Throwable $e) {
            return $this->queryError('Evacuation report query error', $e);
        }
    }

    public function rescue(Request $request): JsonResponse
    {
        if ($err = $this->verifyHandshake($request)) return $err;
        $request->validate([
            'status'        => 'nullable|string|max:50',
            'incident_type' => 'nullable|string|max:100',
            'date_from'     => 'nullable|date',
            'date_to'       => 'nullable|date|after_or_equal:date_from',
        ]);

        try {
            if (!Schema::hasTable('responder_assignments')) return $this->emptySuccess();

            $records = $this->queryRescueRecords($request)->get();
            $data = $records->map(fn($r) => [
                'id'             => $r->assignment_id ?? $r->id ?? null,
                'status'         => $r->status ?? null,
                'assigned_at'    => $r->assigned_at ?? null,
                'completed_at'   => $r->completed_at ?? null,
                'responder_name' => $r->responder_name ?? null,
                'team'           => ['name' => $r->team_name ?? null, 'type' => $r->team_type ?? null],
            ]);

            return response()->json(['status' => 'success', 'data' => $data]);
        } catch (\Throwable $e) {
            return $this->queryError('Rescue report query error', $e);
        }
    }

    public function logistics(Request $request): JsonResponse
    {
        if ($err = $this->verifyHandshake($request)) return $err;
        $request->validate([
            'status'    => 'nullable|string|max:50',
            'item_type' => 'nullable|string|max:100',
            'date_from' => 'nullable|date',
            'date_to'   => 'nullable|date|after_or_equal:date_from',
        ]);

        try {
            if (!Schema::hasTable('resource_requests')) return $this->emptySuccess();

            $records = $this->queryLogisticsRecords($request)->get();
            $data = $records->map(fn($r) => [
                'id'           => $r->request_id ?? $r->id ?? null,
                'item_type'    => $r->resource_type ?? null,
                'quantity'     => $r->quantity ?? null,
                'requested_at' => $r->created_at ?? null,
                'center_name'  => $r->center_name ?? null,
                'urgency'      => $r->urgency_label ?? null,
                'status'       => ['label' => $r->status_label ?? null, 'key' => $r->status_key ?? null],
            ]);

            return response()->json(['status' => 'success', 'data' => $data]);
        } catch (\Throwable $e) {
            return $this->queryError('Logistics report query error', $e);
        }
    }

    public function storeEvacuation(Request $request): JsonResponse { if ($err = $this->verifyHandshake($request)) return $err; return $this->ingestionNotSupported(); }
    public function storeRescue(Request $request): JsonResponse { if ($err = $this->verifyHandshake($request)) return $err; return $this->ingestionNotSupported(); }
    public function storeLogistics(Request $request): JsonResponse { if ($err = $this->verifyHandshake($request)) return $err; return $this->ingestionNotSupported(); }

    private function verifyHandshake(Request $request): ?JsonResponse
    {
        $provided = $request->header(self::HANDSHAKE_HEADER);
        $secret   = config('app.api_handshake_key');

        if (!is_string($secret) || $secret === '' || !is_string($provided) || !hash_equals($secret, $provided)) {
            return response()->json(['status' => 'error', 'message' => 'Authentication required.'], 401);
        }
        return null;
    }

    private function emptySuccess(): JsonResponse
    {
        return response()->json(['status' => 'success', 'data' => []]);
    }

    private function queryError(string $context, \Throwable $e): JsonResponse
    {
        Log::error($context, ['exception' => $e]);
        return response()->json(['status' => 'error', 'message' => 'Unable to retrieve the report. Please try again later.'], 500);
    }

    private function ingestionNotSupported(): JsonResponse
    {
        return response()->json(['status' => 'error', 'message' => 'Report ingestion is not enabled. SafeTrack retrieves reports directly from configured source APIs.'], 405);
    }
}
