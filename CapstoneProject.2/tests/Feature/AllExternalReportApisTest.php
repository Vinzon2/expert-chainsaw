<?php

namespace Tests\Feature;

use App\Models\Role;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\Client\ConnectionException;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Http;
use Tests\TestCase;

/**
 * Verifies that all external subsystem report APIs (EvaTrack, ResQperation, TrackingAid)
 * function correctly when requesting reports, handling both success and offline/error states.
 */
class AllExternalReportApisTest extends TestCase
{
    use RefreshDatabase;

    protected User $captain;

    protected function setUp(): void
    {
        parent::setUp();

        $captainRole = Role::firstOrCreate(['role_key' => 'admin'], ['name' => 'Captain']);

        $this->captain = User::create([
            'name' => 'Captain Test',
            'email' => 'captain_reports@example.test',
            'username' => 'captain_reports',
            'password' => Hash::make('password'),
            'role_id' => $captainRole->role_id,
            'must_change_password' => false,
            'is_active' => true,
        ]);

        config([
            'services.evatrack.base_url' => 'http://100.73.14.100:9000',
            'services.evatrack.api_key' => 'evatrack_live_sec_9a87f12bc34de56f',
            'services.trackingaid.base_url' => 'http://192.168.110.101:4444',
            'services.trackingaid.api_key' => '78a2348450d5d2c5728e35347dca9cfc6395bbb5b23527ea9d398b81268afbaa',
            'services.resqperations.base_url' => 'http://127.0.0.1:8000/api/v1',
            'services.resqperations.api_key' => '9b6b62d0f2e692dbe2fb9f9d57d27bc983a9220d099b56f3dc8f83ed4fbb7959',
        ]);
    }

    // =========================================================================
    // 1. EvaTrack Report API Tests
    // =========================================================================

    public function test_evatrack_report_request_success_and_ui_display(): void
    {
        $downloadUrl = 'http://100.73.14.100:9000/api/v1/external/reports/download/evatrack_gen_001.pdf';

        Http::fake([
            'http://100.73.14.100:9000/api/v1/external/reports/generate' => Http::response([
                'download_url' => $downloadUrl,
            ], 200),
            'http://100.73.14.100:9000/api/v1/external/reports*' => Http::response([
                'data' => [],
            ]),
        ]);

        // Submit report request to EvaTrack
        $this->actingAs($this->captain)
            ->post(route('admin.reports.evacuation-request'))
            ->assertRedirect(route('admin.reports.evacuation'))
            ->assertSessionHas('success', 'The EvaTrack report is ready to download.');

        // View evacuation page and verify download link
        $this->actingAs($this->captain)
            ->get(route('admin.reports.evacuation'))
            ->assertOk()
            ->assertSee('Generated Reports')
            ->assertSee('General Report')
            ->assertSee('Ready')
            ->assertSee($downloadUrl)
            ->assertSee('Download');

        // Verify request payload and authentication header sent to EvaTrack
        Http::assertSent(function ($request) {
            return $request->url() === 'http://100.73.14.100:9000/api/v1/external/reports/generate'
                && $request->header('X-API-KEY')[0] === 'evatrack_live_sec_9a87f12bc34de56f'
                && $request['report_type'] === 'general'
                && $request['format'] === 'pdf';
        });
    }

    public function test_evatrack_report_request_handles_offline_gracefully(): void
    {
        Http::fake([
            'http://100.73.14.100:9000/api/v1/external/reports/generate' => function () {
                throw new ConnectionException('Connection refused');
            },
            'http://100.73.14.100:9000/api/v1/external/reports*' => Http::response([], 503),
        ]);

        $this->actingAs($this->captain)
            ->post(route('admin.reports.evacuation-request'))
            ->assertRedirect(route('admin.reports.evacuation'))
            ->assertSessionHas('error');
    }

    // =========================================================================
    // 2. ResQperation Report API Tests (API 4.0 Contract)
    // =========================================================================

    public function test_resqperation_report_request_full_lifecycle_submit_poll_and_download(): void
    {
        $signedStatusUrl = 'http://127.0.0.1:8000/api/v1/external/report-requests/resq-uuid-777?signature=abc-signed';
        $downloadUrl = 'http://127.0.0.1:8000/api/v1/external/reports/download/bdrrmc_sitrep_777.pdf?signature=dl-signed';

        Http::fake([
            // 1. Handshake
            'http://127.0.0.1:8000/api/v1/external/reports/handshake' => Http::response([
                'status' => 'success',
                'authenticated' => true,
                'api_version' => '4.0',
            ], 200),
            // 2. Options
            'http://127.0.0.1:8000/api/v1/external/reports/options' => Http::response([
                'data' => [
                    'events' => [
                        ['event_id' => 'evt-landslide-2026', 'name' => 'Landslide Response Operations', 'status' => 'Active'],
                    ],
                    'sitios' => [
                        ['sitio_id' => 710, 'sitio_name' => 'Sitio Alaska'],
                    ],
                    'sections' => [
                        'I' => 'Situation Overview',
                        'II' => 'Affected Population',
                        'IV' => 'Damage Assessment',
                        'V' => 'Search and Rescue',
                        'VI' => 'Evacuation Centers',
                        'VII' => 'Resources Status',
                    ],
                    'formats' => ['pdf', 'csv', 'xlsx'],
                    'all_sitios_value' => 'all',
                    'api_version' => '4.0',
                ],
            ], 200),
            // 3. Submit request (202 Accepted)
            'http://127.0.0.1:8000/api/v1/external/report-requests' => Http::response([
                'status' => 'pending',
                'request_id' => 'resq-uuid-777',
                'prepared_by' => 'Emergency Operations Center: ResQperation System',
                'message' => 'Request received. A RESQPERATION operator must accept it before a file is released.',
                'status_url' => $signedStatusUrl,
            ], 202),
            // 4. Poll signed status URL (without API key)
            $signedStatusUrl => Http::response([
                'data' => [
                    'id' => 'resq-uuid-777',
                    'status' => 'accepted',
                    'decision_note' => 'Approved by duty officer.',
                    'file' => [
                        'status' => 'success',
                        'format' => 'pdf',
                        'file_name' => 'bdrrmc_sitrep_777.pdf',
                        'download_url' => $downloadUrl,
                    ],
                ],
            ], 200),
            // 5. Download binary from signed download URL (without API key)
            $downloadUrl => Http::response('%PDF-1.4 Official Landslide BDRRMC SitRep', 200, [
                'Content-Type' => 'application/pdf',
                'Content-Disposition' => 'attachment; filename="bdrrmc_sitrep_777.pdf"',
            ]),
            'http://127.0.0.1:8000/api/v1/external/reports*' => Http::response([
                'reports' => [],
            ]),
        ]);

        // Visit rescue reports page - options rendered
        $this->actingAs($this->captain)
            ->get(route('admin.reports.rescue'))
            ->assertOk()
            ->assertSee('Landslide Response Operations')
            ->assertSee('API 4.0 Contract');

        // Submit Situation Report Request
        $this->actingAs($this->captain)
            ->post(route('admin.reports.rescue-request'), [
                'event_id' => 'evt-landslide-2026',
                'event_name' => 'Landslide Response Operations',
                'sitio_id' => 'all',
                'sitio_name' => 'All Sitios',
                'included_sections' => ['I', 'II', 'IV', 'V', 'VI', 'VII'],
                'format' => 'pdf',
                'purpose' => 'Urgent situation assessment for landslide-affected areas.',
                'reference' => 'ST-LANDSLIDE-01',
            ])
            ->assertRedirect(route('admin.reports.rescue'))
            ->assertSessionHas('success');

        // Verify payload adheres strictly to v4.0 contract
        Http::assertSent(function ($request) {
            if ($request->url() !== 'http://127.0.0.1:8000/api/v1/external/report-requests') {
                return false;
            }
            $d = $request->data();
            return $d['api_version'] === '4.0'
                && $d['source_system'] === 'safetrack'
                && $d['event_id'] === 'evt-landslide-2026'
                && $d['sitio_id'] === 'all'
                && $d['included_sections'] === ['I', 'II', 'IV', 'V', 'VI', 'VII']
                && $d['format'] === 'pdf'
                && $d['purpose'] === 'Urgent situation assessment for landslide-affected areas.'
                && $d['reference'] === 'ST-LANDSLIDE-01'
                && $request->header('X-API-KEY')[0] === '9b6b62d0f2e692dbe2fb9f9d57d27bc983a9220d099b56f3dc8f83ed4fbb7959';
        });

        // View rescue page - request is listed as Pending
        $this->actingAs($this->captain)
            ->get(route('admin.reports.rescue'))
            ->assertOk()
            ->assertSee('Landslide Response Operations')
            ->assertSee('ST-LANDSLIDE-01')
            ->assertSee('Pending Operator Review')
            ->assertSee('Check Status');

        // Operator review passes -> user clicks Check Status
        $this->actingAs($this->captain)
            ->post(route('admin.reports.rescue-status', 'resq-uuid-777'))
            ->assertRedirect(route('admin.reports.rescue'))
            ->assertSessionHas('success');

        // Verify status check did NOT forward the API key to the signed URL
        Http::assertSent(function ($request) use ($signedStatusUrl) {
            return $request->url() === $signedStatusUrl && !$request->hasHeader('X-API-KEY');
        });

        // View rescue page - now displays Accepted and Download button
        $this->actingAs($this->captain)
            ->get(route('admin.reports.rescue'))
            ->assertOk()
            ->assertSee('Accepted')
            ->assertSee('Download');

        // Download the accepted report
        $download = $this->actingAs($this->captain)
            ->get(route('admin.reports.rescue-download', 'resq-uuid-777'));

        $download->assertOk();
        $this->assertSame('%PDF-1.4 Official Landslide BDRRMC SitRep', $download->getContent());
        $this->assertStringContainsString('application/pdf', $download->headers->get('Content-Type'));

        // Verify file download did NOT forward the API key to the signed download URL
        Http::assertSent(function ($request) use ($downloadUrl) {
            return $request->url() === $downloadUrl && !$request->hasHeader('X-API-KEY');
        });
    }

    public function test_resqperation_report_request_handles_offline_gracefully(): void
    {
        Http::fake([
            'http://127.0.0.1:8000/api/v1/external/report-requests' => function () {
                throw new ConnectionException('Connection refused');
            },
            'http://127.0.0.1:8000/api/v1/external/reports*' => Http::response([], 503),
        ]);

        $this->actingAs($this->captain)
            ->post(route('admin.reports.rescue-request'), [
                'event_id' => 'evt-test-offline',
                'sitio_id' => 'all',
                'included_sections' => ['I', 'II'],
                'format' => 'pdf',
                'purpose' => 'Testing offline error handling',
            ])
            ->assertRedirect(route('admin.reports.rescue'))
            ->assertSessionHas('error');
    }

    // =========================================================================
    // 3. TrackingAid Report API Tests
    // =========================================================================

    public function test_trackingaid_report_request_success_and_ui_display(): void
    {
        $downloadUrl = 'http://192.168.110.101:4444/api/v1/external/reports/download/ta_general_report.pdf';

        Http::fake([
            'http://192.168.110.101:4444/api/v1/external/reports/generate' => Http::response([
                'download_url' => $downloadUrl,
            ], 200),
            'http://192.168.110.101:4444/api/v1/external/reports*' => Http::response([
                'data' => [],
            ]),
        ]);

        // Submit report request to TrackingAid
        $this->actingAs($this->captain)
            ->post(route('admin.reports.logistics-request'))
            ->assertRedirect(route('admin.reports.logistics'))
            ->assertSessionHas('success', 'The TrackingAid report is ready to download.');

        // View logistics page and verify download link
        $this->actingAs($this->captain)
            ->get(route('admin.reports.logistics'))
            ->assertOk()
            ->assertSee('Generated Reports')
            ->assertSee('General Report')
            ->assertSee('Ready')
            ->assertSee($downloadUrl)
            ->assertSee('Download');

        // Verify request payload and authentication header sent to TrackingAid
        Http::assertSent(function ($request) {
            return $request->url() === 'http://192.168.110.101:4444/api/v1/external/reports/generate'
                && $request->header('X-API-KEY')[0] === '78a2348450d5d2c5728e35347dca9cfc6395bbb5b23527ea9d398b81268afbaa'
                && $request['report_type'] === 'general'
                && $request['format'] === 'pdf';
        });
    }

    public function test_trackingaid_report_request_fallback_path_when_primary_is_404(): void
    {
        $downloadUrl = 'http://192.168.110.101:4444/download/ta_fallback.pdf';

        Http::fake([
            'http://192.168.110.101:4444/api/v1/external/reports/generate' => Http::response(['message' => 'Not Found'], 404),
            'http://192.168.110.101:4444/api/reports/generate' => Http::response([
                'download_url' => $downloadUrl,
            ], 200),
            'http://192.168.110.101:4444/api/v1/external/reports*' => Http::response(['data' => []]),
        ]);

        $this->actingAs($this->captain)
            ->post(route('admin.reports.logistics-request'))
            ->assertRedirect(route('admin.reports.logistics'))
            ->assertSessionHas('success', 'The TrackingAid report is ready to download.');

        $this->actingAs($this->captain)
            ->get(route('admin.reports.logistics'))
            ->assertOk()
            ->assertSee($downloadUrl);
    }

    public function test_trackingaid_report_request_handles_offline_gracefully(): void
    {
        Http::fake([
            'http://192.168.110.101:4444/api/v1/external/reports/generate' => function () {
                throw new ConnectionException('Connection refused');
            },
            'http://192.168.110.101:4444/api/v1/external/reports*' => Http::response([], 503),
        ]);

        $this->actingAs($this->captain)
            ->post(route('admin.reports.logistics-request'))
            ->assertRedirect(route('admin.reports.logistics'))
            ->assertSessionHas('error');
    }
}
