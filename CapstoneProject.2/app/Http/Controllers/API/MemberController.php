<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Http\Requests\API\StoreMemberApiRequest;
use App\Http\Requests\API\UpdateMemberApiRequest;
use App\Models\Member;
use App\Services\MemberDataBuilder;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;

class MemberController extends Controller
{
    private const WITH_PATH = 'household.address.barangay.city.province.region';

    public function index(): JsonResponse
    {
        try {
            return response()->json([
                'status' => 'success',
                'data'   => Member::with(self::WITH_PATH)->paginate(15),
            ]);
        } catch (\Exception $e) {
            Log::error('API Member index error: ' . $e->getMessage());
            return $this->serverError('Failed to load members');
        }
    }

    public function store(StoreMemberApiRequest $request): JsonResponse
    {
        try {
            $validated = $request->validated();
            $validated['occupation'] = $validated['occupation'] ?? $validated['profession'] ?? null;

            $member = DB::transaction(function () use ($validated) {
                return Member::create(MemberDataBuilder::build($validated, $validated['household_id']));
            });

            return response()->json([
                'status'  => 'success',
                'message' => 'Member created successfully',
                'data'    => $member->load(self::WITH_PATH),
            ], 201);
        } catch (\Exception $e) {
            report($e);
            return $this->serverError('Failed to create member');
        }
    }

    public function show(string $id): JsonResponse
    {
        try {
            $member = Member::with(self::WITH_PATH)->findOrFail($id);
            return response()->json(['status' => 'success', 'data' => $member]);
        } catch (\Illuminate\Database\Eloquent\ModelNotFoundException) {
            return $this->notFound('Member not found');
        } catch (\Exception $e) {
            Log::error('API Member show error: ' . $e->getMessage());
            return $this->serverError('Failed to load member');
        }
    }

    public function update(UpdateMemberApiRequest $request, string $id): JsonResponse
    {
        try {
            $member    = Member::findOrFail($id);
            $validated = $request->validated();

            $validated['occupation'] = $validated['occupation'] ?? $validated['profession'] ?? null;
            unset($validated['profession']);

            $updateData = MemberDataBuilder::buildUpdateData($member, $validated);
            DB::transaction(fn() => $member->update($updateData));

            return response()->json([
                'status'  => 'success',
                'message' => 'Member updated successfully',
                'data'    => $member->fresh()->load(self::WITH_PATH),
            ]);
        } catch (\Illuminate\Database\Eloquent\ModelNotFoundException) {
            return $this->notFound('Member not found');
        } catch (\Exception $e) {
            report($e);
            return $this->serverError('Failed to update member');
        }
    }

    public function destroy(string $id): JsonResponse
    {
        try {
            DB::transaction(function () use ($id) {
                $member = Member::findOrFail($id);
                $member->delete();
            });
            return response()->json(['status' => 'success', 'message' => 'Member deleted successfully']);
        } catch (\Illuminate\Database\Eloquent\ModelNotFoundException) {
            return $this->notFound('Member not found');
        } catch (\Exception $e) {
            report($e);
            return $this->serverError('Failed to delete member');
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