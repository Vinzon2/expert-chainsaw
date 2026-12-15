<?php

namespace App\Http\Controllers;

use App\Services\HouseholdCsvImportService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Log;

class CSVUploadController extends Controller
{
    /**
     * Show CSV upload form.
     */
    public function uploadForm()
    {
        $this->authorize('create', \App\Models\Household::class);

        return view('admin.csv-upload');
    }

    /**
     * Process CSV upload.
     */
    public function upload(Request $request, HouseholdCsvImportService $service)
    {
        $this->authorize('create', \App\Models\Household::class);
        @set_time_limit(300);

        try {
            $request->validate([
                'csv_file' => 'required|file|mimes:csv,txt|max:10240',
            ]);

            $file = $request->file('csv_file');

            if (!$file->isValid() || !$file->isReadable()) {
                return back()->with('error', 'Uploaded file is not valid or readable.');
            }

            $tempFilePath = $file->getRealPath();

            if (!file_exists($tempFilePath)) {
                return back()->with('error', 'Temporary file could not be accessed. Please try again.');
            }

            $result = $service->import($tempFilePath, auth()->id());

            $uploadedCount = (int) ($result['stats']['success'] ?? 0);
            $failedCount   = (int) ($result['stats']['failed'] ?? 0);

            if ($uploadedCount === 0 && $failedCount > 0) {
                return redirect()
                    ->route('admin.households.index')
                    ->with('error', $result['message'] . ' (Records may already exist in the database.)');
            }

            return redirect()
                ->route('admin.households.index')
                ->with('success', $result['message']);

        } catch (\Illuminate\Validation\ValidationException $e) {
            return back()
                ->withErrors($e->errors())
                ->with('error', 'Please fix the validation errors and try again.');

        } catch (\Exception $e) {
            Log::error('CSV upload failed.', ['exception' => $e]);
            return back()->withInput()->with('error', 'Import failed. Please check the file and try again.');
        }
    }
}
