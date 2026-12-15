<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Http\Controllers\Admin\Traits\HouseholdAddressManagementTrait;
use App\Http\Controllers\Admin\Traits\HouseholdQueryScopeTrait;
use App\Http\Requests\Admin\AdminStoreHouseholdRequest;
use App\Http\Requests\Admin\AdminUpdateHouseholdRequest;
use App\Models\Barangay;
use App\Models\Household;
use App\Services\Household\HouseholdCreationAction;
use App\Services\Household\HouseholdLifecycleAction;
use App\Services\HouseholdAccountService;
use Illuminate\Http\Request;

class HouseholdAdminController extends Controller
{
    use HouseholdAddressManagementTrait, HouseholdQueryScopeTrait;

    public function index(Request $request)
    {
        return view('admin.households.index', $this->buildIndexData($request));
    }

    public function create()
    {
        $barangay = Barangay::resolveActive() ?? Barangay::firstOrFail();
        return view('admin.households.create', [
            'barangayId' => $barangay->barangay_id,
            ...$this->locationOptions($barangay->barangay_id),
        ]);
    }

    public function store(AdminStoreHouseholdRequest $request, HouseholdAccountService $accountService, HouseholdCreationAction $creator)
    {
        $barangay = Barangay::resolveActive() ?? Barangay::firstOrFail();
        $validated = $request->validated();

        try {
            $address = $this->createAddressIfProvided($validated, $barangay->barangay_id);
            [$household, $accountResult] = $creator->execute($validated, $address, $accountService);

            $redirect = redirect()->route('admin.households.index')
                ->with('success', "Household '{$household->household_id}' created successfully.");

            if ($accountResult) {
                $redirect->with('new_account', [
                    'username' => $accountResult['user']->username,
                    'email'    => $accountResult['user']->email,
                    'password' => $accountResult['password'],
                ]);
            }
            return $redirect;
        } catch (\Exception $e) {
            report($e);
            return back()->withInput()->with('error', 'Unable to create the household. Please check the information and try again.');
        }
    }

    public function show(Household $household)
    {
        $household->load([
            'address.barangay.city.province.region',
            'address.sitio',
            'address.purok',
            'members' => fn($q) => ($household->trashed() ? $q->withTrashed() : $q)
                ->withoutGlobalScope('hhMembersOnly')
                ->orderByDesc('is_household_head')
                ->orderBy('last_name', 'asc')
                ->orderBy('first_name', 'asc'),
            'user'
        ]);
        return view('admin.households.show', compact('household'));
    }

    public function edit(Household $household)
    {
        $household->load('address');
        $activeBarangay = Barangay::resolveActive() ?? Barangay::firstOrFail();
        $barangayId = $household->address?->barangay_id ?? $activeBarangay->barangay_id;

        return view('admin.households.edit', [
            'household'  => $household,
            'barangayId' => $barangayId,
            ...$this->locationOptions($barangayId),
        ]);
    }

    public function update(AdminUpdateHouseholdRequest $request, Household $household)
    {
        $activeBarangay = Barangay::resolveActive() ?? Barangay::firstOrFail();
        $barangayId = $household->address?->barangay_id ?? $activeBarangay->barangay_id;

        try {
            $this->updateHouseholdAndAddress($household, $request->validated(), $barangayId);
            return redirect()->route('admin.households.show', $household)
                ->with('success', 'Household updated successfully!');
        } catch (\Exception $e) {
            report($e);
            return back()->withInput()->with('error', 'Unable to update the household. Please try again.');
        }
    }

    public function destroy(Household $household, HouseholdLifecycleAction $lifecycle)
    {
        try {
            $id = $household->household_id;
            $lifecycle->archive($household);
            return redirect()->route('admin.households.index')->with('success', "Household '{$id}' archived successfully.");
        } catch (\Exception $e) {
            report($e);
            return back()->with('error', 'Unable to archive the household. Please try again.');
        }
    }

    public function restore(string $id, HouseholdLifecycleAction $lifecycle)
    {
        try {
            $lifecycle->restore($id);
            return redirect()->route('admin.households.index', ['status' => 'archived'])->with('success', "Household '{$id}' restored successfully.");
        } catch (\Exception $e) {
            report($e);
            return back()->with('error', 'Unable to restore the household. Please try again.');
        }
    }

    public function forceDelete(string $id, HouseholdLifecycleAction $lifecycle)
    {
        abort_unless(auth()->user()?->isSuperAdmin(), 403, 'Only Super Admin can permanently delete records.');

        try {
            $lifecycle->forceDelete($id);
            return redirect()->route('admin.households.index', ['status' => 'archived'])->with('success', "Household '{$id}' permanently deleted.");
        } catch (\Exception $e) {
            report($e);
            return back()->with('error', 'Unable to permanently delete the household. Please try again.');
        }
    }

    public function uploadCsv(Request $request, Household $household)
    {
        return back()->with('info', 'CSV upload feature is being integrated. Please use the manual form for now.');
    }
}
