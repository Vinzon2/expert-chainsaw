<?php

namespace Tests\Feature;

use App\Models\Role;
use App\Models\User;
use App\Services\ResQperationReportService;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Http;
use InvalidArgumentException;
use Tests\TestCase;

class ResQperationReportTest extends TestCase
{
    use RefreshDatabase;

    protected User $captain;
    protected string $apiKey = '9b6b62d0f2e692dbe2fb9f9d57d27bc983a9220d099b56f3dc8f83ed4fbb7959';
    protected string $baseUrl = 'http://127.0.0.1:8000/api/v1';

    protected function setUp(): void
    {
        parent::setUp();

        $captainRole = Role::firstOrCreate(['role_key' => 'admin'], ['name' => 'Captain']);

        $this->captain = User::create([
            'name' => 'Captain Test',
            'email' => 'captain@example.test',
            'username' => 'captain',
            'password' => Hash::make('password'),
            'role_id' => $captainRole->role_id,
            'must_change_password' => false,
            'is_active' => true,
        ]);

        config([
            'services.resqperations.base_url' => $this->baseUrl,
            'services.resqperations.api_key' => $this->apiKey,
        ]);
    }

    public function test_resqperation_service_normalizes_base_url(): void
    {
        config(['services.resqperations.base_url' => 'http://127.0.0.1:8000']);
        $service = app(ResQperationReportService::class);
        $this->assertSame('http://127.0.0.1:8000/api/v1', $service->getBaseUrl());

        config(['services.resqperations.base_url' => 'http://127.0.0.1:8000/api/v1/']);
        $this->assertSame('http://127.0.0.1:8000/api/v1', $service->getBaseUrl());
    }

    public function test_resqperation_handshake_verifies_api_version_4_0_and_authentication(): void
    {
        Http::fake([
            'http://127.0.0.1:8000/api/v1/external/reports/handshake' => Http::response([
                'status' => 'success',
                'authenticated' => true,
                'source' => 'RESQPERATION',
                'api_version' => '4.0',
                'situation_sections' => ['I', 'II', 'IV', 'V', 'VI', 'VII'],
                'request_endpoint' => '/api/v1/external/report-requests',
                'options_endpoint' => '/api/v1/external/reports/options',
                'all_sitios_value' => 'all',
                'formats' => ['pdf', 'csv', 'xlsx'],
                'expires_in_minutes' => 30,
            ], 200),
        ]);

        $service = app(ResQperationReportService::class);
        $result = $service->handshake();

        $this->assertTrue($result['authenticated']);
        $this->assertSame('4.0', $result['api_version']);

        Http::assertSent(function ($request) {
            return $request->url() === 'http://127.0.0.1:8000/api/v1/external/reports/handshake'
                && $request->header('X-API-KEY')[0] === $this->apiKey
                && $request->header('Accept')[0] === 'application/json'
                && $request->method() === 'POST';
        });
    }

    public function test_resqperation_options_loads_database_backed_choices(): void
    {
        Http::fake([
            'http://127.0.0.1:8000/api/v1/external/reports/options' => Http::response([
                'data' => [
                    'events' => [
                        [
                            'event_id' => 'evt-flood-2026',
                            'name' => 'Flood Response - Oct 2026',
                            'status' => 'Active',
                        ],
                    ],
                    'sitios' => [
                        ['sitio_id' => 710, 'sitio_name' => 'Sitio Alaska'],
                        ['sitio_id' => 165, 'sitio_name' => 'Sitio Zapatera'],
                    ],
                    'sections' => [
                        'I' => 'Situation Overview',
                        'II' => 'Status of Affected Areas and Population',
                        'IV' => 'Damage Assessment',
                        'V' => 'Search, Rescue and Retrieval Operations',
                        'VI' => 'Status of Evacuation Centers',
                        'VII' => 'Resources Status',
                    ],
                    'formats' => ['pdf', 'csv', 'xlsx'],
                    'all_sitios_value' => 'all',
                    'api_version' => '4.0',
                ],
            ], 200),
        ]);

        $service = app(ResQperationReportService::class);
        $options = $service->loadOptions();

        $this->assertCount(1, $options['events']);
        $this->assertSame('evt-flood-2026', $options['events'][0]['event_id']);
        $this->assertCount(2, $options['sitios']);
        $this->assertSame('all', $options['all_sitios_value']);
        $this->assertSame('4.0', $options['api_version']);
    }

    public function test_resqperation_rejects_retired_section_three(): void
    {
        $service = app(ResQperationReportService::class);

        $this->expectException(InvalidArgumentException::class);
        $this->expectExceptionMessage('Section III is retired in API v4.0');

        $service->submitReportRequest([
            'event_id' => 'evt-flood-2026',
            'sitio_id' => 'all',
            'included_sections' => ['I', 'III'],
            'format' => 'pdf',
            'purpose' => 'Test disaster relief assessment',
        ]);
    }

    public function test_resqperation_submission_payload_matches_v4_contract(): void
    {
        $signedStatusUrl = 'http://127.0.0.1:8000/api/v1/external/report-requests/7d665570-58a8-4ee1-a903-c68745e0fe10?signature=valid-server-sig';

        Http::fake([
            'http://127.0.0.1:8000/api/v1/external/report-requests' => Http::response([
                'status' => 'pending',
                'request_id' => '7d665570-58a8-4ee1-a903-c68745e0fe10',
                'prepared_by' => 'Emergency Operations Center: ResQperation System',
                'message' => 'Request received. A RESQPERATION operator must accept it before a file is released.',
                'status_url' => $signedStatusUrl,
            ], 202),
        ]);

        $service = app(ResQperationReportService::class);
        $result = $service->submitReportRequest([
            'event_id' => 'evt-flood-2026',
            'sitio_id' => '710',
            'included_sections' => ['I', 'II', 'IV', 'V', 'VI', 'VII'],
            'format' => 'pdf',
            'purpose' => 'Post-disaster assessment and coordination of rescue operations.',
            'reference' => 'ST-2026-001',
        ]);

        $this->assertSame('7d665570-58a8-4ee1-a903-c68745e0fe10', $result['request_id']);
        $this->assertSame($signedStatusUrl, $result['status_url']);
        $this->assertSame('pending', $result['status']);

        Http::assertSent(function ($request) {
            $data = $request->data();

            return $request->url() === 'http://127.0.0.1:8000/api/v1/external/report-requests'
                && $request->header('X-API-KEY')[0] === $this->apiKey
                && $data['api_version'] === '4.0'
                && $data['source_system'] === 'safetrack'
                && $data['event_id'] === 'evt-flood-2026'
                && $data['sitio_id'] === '710'
                && $data['included_sections'] === ['I', 'II', 'IV', 'V', 'VI', 'VII']
                && $data['format'] === 'pdf'
                && $data['purpose'] === 'Post-disaster assessment and coordination of rescue operations.'
                && $data['reference'] === 'ST-2026-001';
        });
    }

    public function test_resqperation_status_polling_uses_exact_signed_status_url_without_api_key(): void
    {
        $signedStatusUrl = 'http://127.0.0.1:8000/api/v1/external/report-requests/7d665570-58a8-4ee1-a903-c68745e0fe10?signature=valid-server-sig';
        $downloadUrl = 'http://127.0.0.1:8000/api/v1/external/reports/download/sitrep_20261019.pdf?expires=1729340000&signature=download-sig';

        Http::fake([
            $signedStatusUrl => Http::response([
                'data' => [
                    'id' => '7d665570-58a8-4ee1-a903-c68745e0fe10',
                    'status' => 'accepted',
                    'decision_note' => 'Approved by duty officer',
                    'file' => [
                        'status' => 'success',
                        'format' => 'pdf',
                        'file_name' => 'sitrep_20261019.pdf',
                        'download_url' => $downloadUrl,
                        'expires_at' => '2026-10-19T18:00:00+08:00',
                        'expires_in_minutes' => 30,
                    ],
                ],
            ], 200),
        ]);

        $service = app(ResQperationReportService::class);
        $stored = [
            'id' => '7d665570-58a8-4ee1-a903-c68745e0fe10',
            'status_url' => $signedStatusUrl,
            'status' => 'pending',
        ];

        $updated = $service->refreshRequestStatus($stored);

        $this->assertSame('accepted', $updated['status']);
        $this->assertSame($downloadUrl, $updated['download_url']);
        $this->assertSame('Approved by duty officer', $updated['decision_note']);

        // Verify that X-API-KEY was NOT sent to signed status URL
        Http::assertSent(function ($request) use ($signedStatusUrl) {
            return $request->url() === $signedStatusUrl && !$request->hasHeader('X-API-KEY');
        });
    }

    public function test_resqperation_download_fetches_binary_file_from_signed_url_without_api_key(): void
    {
        $downloadUrl = 'http://127.0.0.1:8000/api/v1/external/reports/download/sitrep_20261019.pdf?expires=1729340000&signature=download-sig';
        $dummyPdfContent = "%PDF-1.4 Fake PDF Content for ResQperation SitRep";

        Http::fake([
            $downloadUrl => Http::response($dummyPdfContent, 200, [
                'Content-Type' => 'application/pdf',
                'Content-Disposition' => 'attachment; filename="sitrep_20261019.pdf"',
            ]),
        ]);

        $service = app(ResQperationReportService::class);
        $file = $service->downloadReportFile($downloadUrl);

        $this->assertSame($dummyPdfContent, $file['content']);
        $this->assertSame('application/pdf', $file['content_type']);
        $this->assertSame('sitrep_20261019.pdf', $file['file_name']);

        // Verify that X-API-KEY was NOT sent to signed download URL
        Http::assertSent(function ($request) use ($downloadUrl) {
            return $request->url() === $downloadUrl && !$request->hasHeader('X-API-KEY');
        });
    }

    public function test_full_rescue_ui_report_workflow_submit_poll_and_download(): void
    {
        $signedStatusUrl = 'http://127.0.0.1:8000/api/v1/external/report-requests/req-uuid-999?signature=status-sig';
        $downloadUrl = 'http://127.0.0.1:8000/api/v1/external/reports/download/report.pdf?signature=dl-sig';

        Http::fake([
            'http://127.0.0.1:8000/api/v1/external/reports/options' => Http::response([
                'data' => [
                    'events' => [
                        ['event_id' => 'evt-typhoon-2026', 'name' => 'Typhoon Kristine Response', 'status' => 'Active'],
                    ],
                    'sitios' => [
                        ['sitio_id' => 710, 'sitio_name' => 'Sitio Alaska'],
                    ],
                    'sections' => ['I' => 'Overview', 'II' => 'Population'],
                    'formats' => ['pdf', 'csv', 'xlsx'],
                    'all_sitios_value' => 'all',
                    'api_version' => '4.0',
                ],
            ]),
            'http://127.0.0.1:8000/api/v1/external/report-requests' => Http::response([
                'status' => 'pending',
                'request_id' => 'req-uuid-999',
                'prepared_by' => 'Emergency Operations Center: ResQperation System',
                'message' => 'Request received. A RESQPERATION operator must accept it before a file is released.',
                'status_url' => $signedStatusUrl,
            ], 202),
            $signedStatusUrl => Http::response([
                'data' => [
                    'id' => 'req-uuid-999',
                    'status' => 'accepted',
                    'file' => [
                        'status' => 'success',
                        'format' => 'pdf',
                        'file_name' => 'typhoon_report.pdf',
                        'download_url' => $downloadUrl,
                    ],
                ],
            ], 200),
            $downloadUrl => Http::response('%PDF-1.4 Official Report Content', 200, [
                'Content-Type' => 'application/pdf',
                'Content-Disposition' => 'attachment; filename="typhoon_report.pdf"',
            ]),
            'http://127.0.0.1:8000/api/v1/external/reports*' => Http::response([
                'reports' => [],
            ]),
        ]);

        // 1. Visit rescue page
        $this->actingAs($this->captain)
            ->get(route('admin.reports.rescue'))
            ->assertOk()
            ->assertSee('Rescue Operations — ResQperations')
            ->assertSee('API 4.0 Contract')
            ->assertSee('Typhoon Kristine Response');

        // 2. Submit report request via modal form
        $this->actingAs($this->captain)
            ->post(route('admin.reports.rescue-request'), [
                'event_id' => 'evt-typhoon-2026',
                'event_name' => 'Typhoon Kristine Response',
                'sitio_id' => 'all',
                'sitio_name' => 'All Sitios',
                'included_sections' => ['I', 'II', 'IV'],
                'format' => 'pdf',
                'purpose' => 'Official situation assessment for disaster relief.',
                'reference' => 'SAFE-TYPHOON-01',
            ])
            ->assertRedirect(route('admin.reports.rescue'))
            ->assertSessionHas('success');

        // 3. Page shows request in pending status
        $this->actingAs($this->captain)
            ->get(route('admin.reports.rescue'))
            ->assertOk()
            ->assertSee('Typhoon Kristine Response')
            ->assertSee('SAFE-TYPHOON-01')
            ->assertSee('Pending Operator Review')
            ->assertSee('Check Status');

        // 4. Poll/check status
        $this->actingAs($this->captain)
            ->post(route('admin.reports.rescue-status', 'req-uuid-999'))
            ->assertRedirect(route('admin.reports.rescue'))
            ->assertSessionHas('success');

        // 5. Page now shows Accepted and Download button
        $this->actingAs($this->captain)
            ->get(route('admin.reports.rescue'))
            ->assertOk()
            ->assertSee('Accepted')
            ->assertSee('Download');

        // 6. Download the accepted report
        $downloadResponse = $this->actingAs($this->captain)
            ->get(route('admin.reports.rescue-download', 'req-uuid-999'));

        $downloadResponse->assertOk();
        $this->assertSame('%PDF-1.4 Official Report Content', $downloadResponse->getContent());
        $this->assertStringContainsString('application/pdf', $downloadResponse->headers->get('Content-Type'));
    }
}
