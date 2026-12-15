<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Models\Household;
use App\Models\Member;
use App\Models\Sitio;
use App\Services\Formatters\ExternalHouseholdFormatter;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;

class ExternalHouseholdApiController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        try {
            $query = Household::with([
                'address.sitio', 'address.barangay.city',
                'members' => fn ($q) => $q->orderBy('is_household_head', 'desc')->orderBy('member_id', 'asc')
            ]);

            if ($request->filled('sitio_id')) {
                $query->whereHas('address', fn ($q) => $q->where('sitio_id', $request->input('sitio_id')));
            }
            if ($request->filled('household_id')) {
                $query->where('household_id', $request->input('household_id'));
            }
            if ($request->filled('search')) {
                $s = trim($request->input('search'));
                $query->where(fn ($q) => $q->where('household_name', 'like', "%{$s}%")->orWhere('household_id', 'like', "%{$s}%")->orWhere('contact_number', 'like', "%{$s}%")
                    ->orWhereHas('members', fn ($mq) => $mq->where('first_name', 'like', "%{$s}%")->orWhere('last_name', 'like', "%{$s}%")));
            }
            if ($request->boolean('vulnerable')) {
                $query->whereHas('members', fn ($q) => $q->where('is_pwd', 1)->orWhere('is_senior', 1)->orWhere('is_pregnant', 1));
            }

            $perPage = min((int) $request->input('per_page', 25), 100);
            $paginated = $query->latest('created_at')->paginate($perPage);

            return response()->json([
                'status' => 'success',
                'client' => $request->attributes->get('collaborator_name', 'External Client'),
                'meta'   => [
                    'current_page' => $paginated->currentPage(),
                    'per_page'     => $paginated->perPage(),
                    'total'        => $paginated->total(),
                    'last_page'    => $paginated->lastPage(),
                ],
                'data'   => $paginated->getCollection()->map(fn ($h) => ExternalHouseholdFormatter::formatHousehold($h)),
            ]);
        } catch (\Exception $e) {
            Log::error('External API Households index error: ' . $e->getMessage());
            return response()->json(['status' => 'error', 'message' => 'Failed to retrieve households. ' . $e->getMessage()], 500);
        }
    }

    public function show(string $id, Request $request): JsonResponse
    {
        try {
            $household = Household::with([
                'address.sitio', 'address.barangay.city',
                'members' => fn ($q) => $q->orderBy('is_household_head', 'desc')->orderBy('member_id', 'asc')
            ])->where('household_id', $id)->first();

            if (!$household) {
                return response()->json(['status' => 'error', 'message' => "Household with ID '{$id}' was not found."], 404);
            }

            return response()->json(['status' => 'success', 'data' => ExternalHouseholdFormatter::formatHousehold($household)]);
        } catch (\Exception $e) {
            Log::error('External API Household show error: ' . $e->getMessage());
            return response()->json(['status' => 'error', 'message' => 'Failed to retrieve household details.'], 500);
        }
    }

    public function sitios(): JsonResponse
    {
        try {
            $sitios = Sitio::orderBy('sitio_id')->get()->map(function ($sitio) {
                $puroks = DB::table('puroks')->where('sitio_id', $sitio->sitio_id)->orderBy('purok_id')->get(['purok_id', 'purok_name']);
                return [
                    'sitio_id'     => (int) $sitio->sitio_id,
                    'sitio_name'   => $sitio->sitio_name,
                    'barangay_id'  => (int) $sitio->barangay_id,
                    'purok_count'  => $puroks->count(),
                    'puroks'       => $puroks,
                ];
            });

            return response()->json(['status' => 'success', 'barangay' => 'Mambaling, Cebu City', 'total_sitios' => $sitios->count(), 'data' => $sitios]);
        } catch (\Exception $e) {
            Log::error('External API Sitios index error: ' . $e->getMessage());
            return response()->json(['status' => 'error', 'message' => 'Failed to retrieve sitios list.'], 500);
        }
    }

    public function members(Request $request): JsonResponse
    {
        try {
            $query = Member::with(['household.address.sitio']);

            if ($request->filled('household_id')) $query->where('household_id', $request->input('household_id'));
            if ($request->filled('sitio_id')) $query->whereHas('household.address', fn ($q) => $q->where('sitio_id', $request->input('sitio_id')));
            if ($request->boolean('is_pwd')) $query->where('is_pwd', 1);
            if ($request->boolean('is_senior')) $query->where('is_senior', 1);
            if ($request->boolean('is_pregnant')) $query->where('is_pregnant', 1);

            $perPage = min((int) $request->input('per_page', 50), 100);
            $paginated = $query->orderBy('member_id', 'asc')->paginate($perPage);

            return response()->json([
                'status' => 'success',
                'meta'   => [
                    'current_page' => $paginated->currentPage(),
                    'per_page'     => $paginated->perPage(),
                    'total'        => $paginated->total(),
                    'last_page'    => $paginated->lastPage(),
                ],
                'data'   => $paginated->getCollection()->map(fn ($m) => ExternalHouseholdFormatter::formatMemberDetailed($m)),
            ]);
        } catch (\Exception $e) {
            Log::error('External API Members index error: ' . $e->getMessage());
            return response()->json(['status' => 'error', 'message' => 'Failed to retrieve members list.'], 500);
        }
    }
}
