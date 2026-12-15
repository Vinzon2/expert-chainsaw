<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Http\Controllers\Admin\Traits\DemographicLookupTrait;
use App\Http\Controllers\Admin\Traits\ResidentQueryScopeTrait;
use App\Http\Requests\Admin\AdminSaveResidentRequest;
use App\Models\Household;
use App\Models\Member;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class ResidentAdminController extends Controller
{
    use DemographicLookupTrait, ResidentQueryScopeTrait;

    public function index(Request $request)
    {
        $request->validate([
            'household_id' => 'nullable|string|exists:households,household_id',
            'category'     => 'nullable|string|in:children,seniors,adults,pwd,pregnant,vulnerable',
            'sitio_id'     => 'nullable|integer|exists:sitios,sitio_id',
            'purok_id'     => 'nullable|integer|exists:puroks,purok_id',
        ]);

        return view('admin.residents.index', $this->buildResidentIndexData($request));
    }

    public function create(Household $household)
    {
        return view('admin.residents.create', [
            'household' => $household,
            ...$this->getDemographicLookupData(),
        ]);
    }

    public function store(AdminSaveResidentRequest $request, Household $household)
    {
        $validated = $request->validated();
        $isPregnant = ($validated['sex'] === 'F') && $request->boolean('is_pregnant');
        $attributes = $this->formatResidentAttributes($validated, $isPregnant);
        $attributes['household_id'] = $household->household_id;

        try {
            $member = DB::transaction(function () use ($attributes) {
                return Member::create($attributes);
            });

            return redirect()->route('admin.households.show', $household)
                ->with('success', "Resident '{$member->name}' added successfully!");
        } catch (\Exception $e) {
            report($e);
            return back()->withInput()->with('error', 'Unable to add the resident. Please try again.');
        }
    }

    public function edit(Member $member)
    {
        return view('admin.residents.edit', [
            'member'    => $member,
            'household' => $member->household,
            ...$this->getDemographicLookupData(),
        ]);
    }

    public function update(AdminSaveResidentRequest $request, Member $member)
    {
        $validated = $request->validated();
        $isPregnant = ($validated['sex'] === 'F') && $request->boolean('is_pregnant');
        $attributes = $this->formatResidentAttributes($validated, $isPregnant);

        try {
            $member->update($attributes);
            return redirect()->route('admin.households.show', $member->household)
                ->with('success', "Resident '{$member->name}' updated successfully!");
        } catch (\Exception $e) {
            report($e);
            return back()->withInput()->with('error', 'Unable to update the resident. Please try again.');
        }
    }

    public function destroy(Member $member)
    {
        try {
            $household = $member->household;
            $name = $member->name;

            DB::transaction(function () use ($member) {
                $member->delete();
            });

            return ($household ? redirect()->route('admin.households.show', $household) : redirect()->route('admin.residents.index'))
                ->with('success', "Resident '{$name}' deleted successfully!");
        } catch (\Exception $e) {
            report($e);
            return back()->with('error', 'Unable to delete the resident. Please try again.');
        }
    }

    public function forceDelete(string $id)
    {
        abort_unless(auth()->user()?->isSuperAdmin(), 403, 'Only Super Admin can permanently delete records.');

        try {
            $member = Member::withTrashed()->where('member_id', $id)->firstOrFail();
            $household = $member->household;
            $name = $member->name;

            DB::transaction(function () use ($member) {
                $member->forceDelete();
            });

            return back()->with('success', "Resident '{$name}' permanently deleted.");
        } catch (\Exception $e) {
            report($e);
            return back()->with('error', 'Unable to permanently delete the resident. Please try again.');
        }
    }
}
