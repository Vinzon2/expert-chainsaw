<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Http\Controllers\Admin\Traits\ManagesPuroksTrait;
use App\Models\Address;
use App\Models\Barangay;
use App\Models\Purok;
use App\Models\Sitio;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\Rule;

class SitioPurokAdminController extends Controller
{
    use ManagesPuroksTrait;

    public function index(Request $request)
    {
        abort_unless(auth()->user()?->canManageSitios(), 403, 'You are not authorized to view sitios.');
        $mambaling = Barangay::resolveActive() ?? Barangay::firstOrFail();
        $search = trim((string) $request->input('search', ''));

        $sitiosQuery = Sitio::with(['puroks' => fn ($q) => $q->orderBy('purok_name')])
            ->where('barangay_id', $mambaling->barangay_id)
            ->withCount(['addresses as households_count' => fn ($q) => $q->whereHas('household')]);

        if ($search !== '') {
            $sitiosQuery->where('sitio_name', 'like', "%{$search}%");
        }

        $sitios = $sitiosQuery->orderBy('sitio_name')->get();

        return view('admin.sitios.index', [
            'barangay'    => $mambaling,
            'sitios'      => $sitios,
            'totalSitios' => $sitios->count(),
            'totalPuroks' => Purok::whereIn('sitio_id', $sitios->pluck('sitio_id'))->count(),
            'search'      => $search,
        ]);
    }

    public function storeSitio(Request $request)
    {
        abort_unless(auth()->user()?->canManageSitios(), 403, 'You are not authorized to add sitios.');
        $mambaling = Barangay::resolveActive() ?? Barangay::firstOrFail();

        $validated = $request->validate([
            'sitio_name' => [
                'required', 'string', 'max:150',
                Rule::unique('sitios', 'sitio_name')->where('barangay_id', $mambaling->barangay_id),
            ],
        ], [
            'sitio_name.unique' => 'A sitio with this name already exists in Barangay Mambaling.',
        ]);

        $sitio = Sitio::create([
            'barangay_id' => $mambaling->barangay_id,
            'sitio_name'  => trim($validated['sitio_name']),
        ]);

        return redirect()->route('admin.sitios.index')
            ->with('success', "Sitio '{$sitio->sitio_name}' has been created successfully.");
    }

    public function updateSitio(Request $request, Sitio $sitio)
    {
        abort_unless(auth()->user()?->canManageSitios(), 403, 'You are not authorized to update sitios.');

        $validated = $request->validate([
            'sitio_name' => [
                'required', 'string', 'max:150',
                Rule::unique('sitios', 'sitio_name')->where('barangay_id', $sitio->barangay_id)->ignore($sitio->sitio_id, 'sitio_id'),
            ],
        ], [
            'sitio_name.unique' => 'A sitio with this name already exists in this barangay.',
        ]);

        $oldName = $sitio->sitio_name;
        $newName = trim($validated['sitio_name']);

        DB::transaction(function () use ($sitio, $newName) {
            $sitio->update(['sitio_name' => $newName]);
        });

        return redirect()->route('admin.sitios.index')
            ->with('success', "Sitio '{$oldName}' updated to '{$newName}' successfully.");
    }

    public function destroySitio(Sitio $sitio)
    {
        abort_unless(auth()->user()?->canDeleteSitios(), 403, 'Only the Super Admin can delete a sitio.');

        $householdCount = Address::where('sitio_id', $sitio->sitio_id)->whereHas('household')->count();
        if ($householdCount > 0) {
            return back()->with('error', "Cannot delete Sitio '{$sitio->sitio_name}' because it has {$householdCount} registered household(s).");
        }

        DB::transaction(function () use ($sitio) {
            Purok::where('sitio_id', $sitio->sitio_id)->delete();
            $sitio->delete();
        });

        return redirect()->route('admin.sitios.index')
            ->with('success', "Sitio '{$sitio->sitio_name}' and its puroks were removed successfully.");
    }
}
