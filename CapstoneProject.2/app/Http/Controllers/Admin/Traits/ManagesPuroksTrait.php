<?php

namespace App\Http\Controllers\Admin\Traits;

use App\Models\Address;
use App\Models\Purok;
use App\Models\Sitio;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Schema;
use Illuminate\Validation\Rule;

trait ManagesPuroksTrait
{
    public function storePurok(Request $request, Sitio $sitio)
    {
        abort_unless(auth()->user()?->canManageSitios(), 403, 'You are not authorized to add puroks.');
        $purokCol = Schema::hasColumn('puroks', 'purok_name') ? 'purok_name' : 'name';

        $validated = $request->validate([
            'purok_name' => ['required', 'string', 'max:100', Rule::unique('puroks', $purokCol)->where('sitio_id', $sitio->sitio_id)],
        ], ['purok_name.unique' => "This purok already exists under Sitio '{$sitio->sitio_name}'."]);

        $purok = Purok::create([
            'sitio_id'   => $sitio->sitio_id,
            'purok_name' => trim($validated['purok_name']),
        ]);

        return redirect()->route('admin.sitios.index')->with('success', "Added '{$purok->purok_name}' under Sitio '{$sitio->sitio_name}'.");
    }

    public function updatePurok(Request $request, Purok $purok)
    {
        abort_unless(auth()->user()?->canManageSitios(), 403, 'You are not authorized to update puroks.');
        $purokCol = Schema::hasColumn('puroks', 'purok_name') ? 'purok_name' : 'name';

        $validated = $request->validate([
            'purok_name' => ['required', 'string', 'max:100', Rule::unique('puroks', $purokCol)->where('sitio_id', $purok->sitio_id)->ignore($purok->purok_id, 'purok_id')],
        ], ['purok_name.unique' => 'A purok with this name already exists under this sitio.']);

        $oldName = $purok->purok_name;
        $newName = trim($validated['purok_name']);
        $purok->update(['purok_name' => $newName]);

        return redirect()->route('admin.sitios.index')->with('success', "Purok '{$oldName}' updated to '{$newName}'.");
    }

    public function destroyPurok(Purok $purok)
    {
        abort_unless(auth()->user()?->canDeleteSitios(), 403, 'Only the Super Admin can delete a purok.');
        $householdCount = Address::where('purok_id', $purok->purok_id)->whereHas('household')->count();

        if ($householdCount > 0) {
            return back()->with('error', "Cannot delete Purok '{$purok->purok_name}' because it is assigned to {$householdCount} household(s).");
        }

        $name = $purok->purok_name;
        $purok->delete();

        return redirect()->route('admin.sitios.index')->with('success', "Purok '{$name}' deleted successfully.");
    }
}
