<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Http\Requests\API\StoreHouseholdApiRequest;
use App\Http\Requests\API\UpdateHouseholdApiRequest;
use App\Models\Household;
use App\Models\Role;
use App\Models\User;
use App\Services\HouseholdApiService;
use App\Services\HouseholdCsvImportService;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;

class HouseholdController extends Controller
{
    public function __construct(
        private readonly HouseholdApiService $apiService
    ) {}

    public function index(Request $request): JsonResponse
    {
        try {
            $query = Household::with(['address.sitio', 'address.barangay.city.province.region', 'members']);
            $this->apiService->applyIndexFilters($query, $request);

            return response()->json(['status' => 'success', 'data' => $query->latest()->paginate(15)]);
        } catch (\Exception $e) {
            Log::error('API Household index error: ' . $e->getMessage());
            return $this->serverError('Failed to load households');
        }
    }

    public function store(StoreHouseholdApiRequest $request): JsonResponse
    {
        try {
            $householdRole = Role::where('name', 'Household')->first();
            if (!$householdRole) {
                return response()->json(['status' => 'error', 'message' => 'Household role not configured. Run seeders.'], 500);
            }

            $household = DB::transaction(
                fn() => $this->apiService->createHouseholdWithMembers($request->validated(), $request->user(), $householdRole)
            );

            return response()->json([
                'status'  => 'success',
                'message' => 'Household created successfully',
                'data'    => $household->load(['address.barangay.city.province.region', 'members']),
            ], 201);
        } catch (\Exception $e) {
            Log::error('API Household store error: ' . $e->getMessage());
            return $this->serverError('Failed to create household');
        }
    }

    public function show(string $id): JsonResponse
    {
        try {
            $household = Household::with(['address.sitio', 'address.barangay.city.province.region', 'members'])->findOrFail($id);
            return response()->json(['status' => 'success', 'data' => $household]);
        } catch (\Illuminate\Database\Eloquent\ModelNotFoundException) {
            return $this->notFound('Household not found');
        } catch (\Exception $e) {
            Log::error('API Household show error: ' . $e->getMessage());
            return $this->serverError('Failed to load household');
        }
    }

    public function update(UpdateHouseholdApiRequest $request, string $id): JsonResponse
    {
        try {
            $household = Household::with('address')->findOrFail($id);
            $val = $request->validated();

            DB::transaction(function () use ($household, $val) {
                $household->address?->update([
                    'street'       => $val['street']       ?? $household->address->street,
                    'purok_sitio'  => $val['purok_sitio']  ?? $household->address->purok_sitio,
                    'full_address' => $val['full_address'] ?? $household->address->full_address,
                ]);
                $household->update([
                    'household_name'    => $val['household_name']    ?? $household->household_name,
                    'email'             => $val['email']             ?? $household->email,
                    'contact_number'    => $val['contact_number']    ?? $household->contact_number,
                    'emergency_contact' => $val['emergency_contact'] ?? $household->emergency_contact,
                ]);
            });

            return response()->json([
                'status'  => 'success',
                'message' => 'Household updated successfully',
                'data'    => $household->fresh()->load(['address.barangay.city.province.region', 'members']),
            ]);
        } catch (\Illuminate\Database\Eloquent\ModelNotFoundException) {
            return $this->notFound('Household not found');
        } catch (\Exception $e) {
            Log::error('API Household update error: ' . $e->getMessage());
            return $this->serverError('Failed to update household');
        }
    }

    public function destroy(string $id): JsonResponse
    {
        try {
            $household = Household::with('address')->findOrFail($id);
            DB::transaction(function () use ($household) {
                $household->members()->delete();
                User::where('household_id', $household->household_id)->delete();
                $household->address?->delete();
                $household->delete();
            });
            return response()->json(['status' => 'success', 'message' => 'Household deleted successfully']);
        } catch (\Illuminate\Database\Eloquent\ModelNotFoundException) {
            return $this->notFound('Household not found');
        } catch (\Exception $e) {
            Log::error('API Household destroy error: ' . $e->getMessage());
            return $this->serverError('Failed to delete household');
        }
    }

    public function uploadCsv(Request $request): JsonResponse
    {
        try {
            $request->validate(['csv_file' => 'required|file|mimes:csv,txt|max:10240']);
            $result = (new HouseholdCsvImportService())->import($request->file('csv_file')->getRealPath(), $request->user()->id);

            return response()->json(['status' => 'success', 'message' => $result['message'], 'stats' => $result['stats']]);
        } catch (\Illuminate\Validation\ValidationException $e) {
            return response()->json(['status' => 'validation_error', 'errors' => $e->errors()], 422);
        } catch (\Exception $e) {
            Log::error('API CSV upload error: ' . $e->getMessage());
            return $this->serverError('CSV import failed. Please check the file format and try again.');
        }
    }

    private function notFound(string $message): JsonResponse
    {
        return response()->json(['status' => 'not_found', 'message' => $message], 404);
    }

    private function serverError(string $message): JsonResponse
    {
        return response()->json(['status' => 'error', 'message' => $message], 500);
    }
}
