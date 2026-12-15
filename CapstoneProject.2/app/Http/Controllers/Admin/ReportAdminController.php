<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Http\Controllers\Admin\Traits\ExternalReportManagementTrait;
use App\Models\Barangay;
use App\Models\Household;
use App\Models\Member;
use App\Services\EvaTrackReportService;
use App\Services\ExternalReportService;
use App\Services\Reports\SafeTrackReportDataService;
use App\Services\ResQperationReportService;
use App\Services\TrackingAidReportService;
use Barryvdh\DomPDF\Facade\Pdf;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;

class ReportAdminController extends Controller
{
    use ExternalReportManagementTrait;

    public function __construct(
        protected ExternalReportService $externalReports,
        protected EvaTrackReportService $evaTrackReports,
        protected TrackingAidReportService $trackingAidReports,
        protected ResQperationReportService $resQperationReports,
        protected SafeTrackReportDataService $safetrackReportService
    ) {}

    public function index(Request $request)
    {
        $request->validate(['barangay_id' => ['nullable', 'integer', 'exists:barangays,barangay_id']]);
        $activeBarangay = Barangay::resolveActive();
        $selectedBarangayId = $request->filled('barangay_id') ? (int) $request->input('barangay_id') : $activeBarangay?->barangay_id;
        $selectedBarangay = Barangay::with('city')->find($selectedBarangayId);

        $addressScope = fn ($q) => $selectedBarangayId === null ? $q->whereRaw('1 = 0') : $q->where('barangay_id', $selectedBarangayId);
        $safetrackHouseholds = Household::whereHas('address', $addressScope)->count();
        $safetrackPopulation = Member::whereHas('household.address', $addressScope)->count();

        $isSqlite = DB::connection()->getDriverName() === 'sqlite';
        $ageRaw = $isSqlite ? "COALESCE(cast(strftime('%Y', 'now') - strftime('%Y', birth_date) as integer), 0)" : "COALESCE(TIMESTAMPDIFF(YEAR, birth_date, CURDATE()), 0)";
        $memberScope = fn($q) => $q->whereHas('household.address', $addressScope);

        $vulnerableCount = Member::where($memberScope)
            ->where(fn($q) => $q->where('is_pwd', true)->orWhere('is_pregnant', true)->orWhereRaw("({$ageRaw}) < 18")->orWhereRaw("({$ageRaw}) >= 60"))
            ->count();

        $vulnerabilityRatio = $safetrackPopulation > 0 ? round(($vulnerableCount / $safetrackPopulation) * 100, 1) : 0.0;
        $externalCounts = $this->externalReports->getAllReportCounts();

        return view('admin.reports.index', [
            'selectedBarangayId'  => $selectedBarangayId,
            'selectedBarangay'    => $selectedBarangay,
            'safetrackHouseholds' => $safetrackHouseholds,
            'safetrackPopulation' => $safetrackPopulation,
            'vulnerableCount'     => $vulnerableCount,
            'vulnerabilityRatio'  => $vulnerabilityRatio,
            'evacuationCount'     => count(session('evatrack_generated_reports', [])),
            'rescueCount'         => count(session('resqperation_generated_reports', [])) + count(session('resqperation_report_requests', [])) + count(session('generated_reports.rescue', [])),
            'logisticsCount'      => count(session('trackingaid_generated_reports', [])) + count(session('generated_reports.logistics', [])),
            'evacuationConnected' => $externalCounts['evacuation_connected'],
            'rescueConnected'     => $externalCounts['rescue_connected'],
            'logisticsConnected'  => $externalCounts['logistics_connected'],
            'availableBarangays'  => Barangay::with('city')->orderBy('barangay_name')->get(),
        ]);
    }

    public function evacuation(Request $request)
    {
        $filters = $this->reportFilters($request);
        $result = $this->externalReports->getEvacuationReports($filters);
        $evatrackOptions = null;
        $evatrackError = null;

        if ($this->evaTrackReports->isConfigured()) {
            try {
                $evatrackOptions = $this->evaTrackReports->loadOptions();
            } catch (\Throwable $e) {
                $evatrackError = $e->getMessage();
            }
        } else {
            $evatrackError = 'EvaTrack API is not configured.';
        }

        return view('admin.reports.evacuation', [
            'reports'          => $result['reports'],
            'connected'        => $result['connected'] || !empty($evatrackOptions),
            'error'            => $result['error'],
            'source'           => 'EvaTrack',
            'filters'          => $filters,
            'generatedReports' => session('evatrack_generated_reports', []),
            'evatrackOptions'  => $evatrackOptions,
            'evatrackError'    => $evatrackError,
            'validSections'    => EvaTrackReportService::SECTION_LABELS,
        ]);
    }

    public function rescue(Request $request)
    {
        $filters = $this->reportFilters($request, ['incident_type' => 'nullable|string|max:100']);
        $result = $this->externalReports->getRescueReports($filters);
        $resqOptions = null;
        $resqError = null;

        if ($this->resQperationReports->isConfigured()) {
            try {
                $resqOptions = $this->resQperationReports->isReachable()
                    ? $this->resQperationReports->loadOptions()
                    : null;
                if (!$this->resQperationReports->isReachable()) {
                    $resqError = 'ResQperation service host is temporarily unreachable.';
                }
            } catch (\Throwable $e) {
                $resqError = $e->getMessage();
            }
        } else {
            $resqError = 'ResQperation API is not configured.';
        }

        return view('admin.reports.rescue', [
            'reports'             => $result['reports'],
            'connected'           => $result['connected'],
            'error'               => $result['error'],
            'source'              => 'ResQperations',
            'filters'             => $filters,
            'generatedReports'    => array_merge(
                session('resqperation_generated_reports', []),
                session('generated_reports.rescue', [])
            ),
            'resqperationOptions' => $resqOptions,
            'resqperationError'   => $resqError,
            'validSections'       => ResQperationReportService::SECTION_LABELS,
        ]);
    }

    public function logistics(Request $request)
    {
        $filters = $this->reportFilters($request, ['resource_type' => 'nullable|string|max:100', 'urgency' => 'nullable|string|max:50']);
        $result = $this->externalReports->getLogisticsReports($filters);

        return view('admin.reports.logistics', [
            'reports'          => $result['reports'],
            'connected'        => $result['connected'],
            'error'            => $result['error'],
            'source'           => 'TrackingAid',
            'filters'          => $filters,
            'generatedReports' => array_merge(session('trackingaid_generated_reports', []), session('generated_reports.logistics', [])),
        ]);
    }

    public function safetrack(Request $request)
    {
        return view('admin.reports.safetrack', $this->safetrackReportService->getData($request));
    }

    public function exportSafetrackPdf(Request $request)
    {
        $data = $this->safetrackReportService->getData($request);
        $slug = Str::slug($data['barangay']?->barangay_name ?? 'mambaling');
        $fileName = 'safetrack_' . $slug . '_report_' . now()->format('Y-m-d_His') . '.pdf';

        return Pdf::loadView('admin.reports.safetrack-pdf', $data)->setPaper('a4', 'portrait')->download($fileName);
    }
}
