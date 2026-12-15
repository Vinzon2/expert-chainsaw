<?php

namespace Tests\Feature;

use App\Models\Address;
use App\Models\Barangay;
use App\Models\City;
use App\Models\CsvUpload;
use App\Models\Household;
use App\Models\Member;
use App\Models\Province;
use App\Models\Region;
use App\Models\Role;
use App\Models\User;
use App\Services\ExternalReportService;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\Request;
use Illuminate\Pagination\LengthAwarePaginator;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Http;
use Tests\TestCase;

class PaginationSettingsTest extends TestCase
{
    use RefreshDatabase;

    protected User $admin;
    protected Barangay $barangay;
    protected Address $address;

    protected function setUp(): void
    {
        parent::setUp();

        $adminRole = Role::firstOrCreate(['role_key' => 'super_admin'], ['name' => 'Super Admin']);

        $this->admin = User::create([
            'name'                 => 'Admin Test',
            'email'                => 'adm_pagination@example.test',
            'username'             => 'admin_pagination',
            'password'             => Hash::make('secret123'),
            'role_id'              => $adminRole->role_id,
            'must_change_password' => false,
            'is_active'            => true,
        ]);

        $region   = Region::create(['name' => 'Region VII']);
        $province = Province::create(['region_id' => $region->region_id, 'name' => 'Cebu']);
        $city     = City::create(['province_id' => $province->province_id, 'name' => 'Cebu City']);
        $this->barangay = Barangay::create(['city_id' => $city->city_id, 'name' => 'Mambaling']);

        $this->address = Address::create([
            'barangay_id' => $this->barangay->barangay_id,
            'purok_sitio' => 'Sitio Camansi',
        ]);
    }

    public function test_household_management_displays_50_records_per_page(): void
    {
        for ($i = 1; $i <= 55; $i++) {
            Household::create([
                'household_id'   => sprintf('HH-2026-%04d', $i),
                'household_code' => sprintf('HH-2026-%04d', $i),
                'household_name' => sprintf('Household Family %02d', $i),
                'address_id'     => $this->address->address_id,
                'created_by'     => $this->admin->user_id,
            ]);
        }

        $response = $this->actingAs($this->admin)->get(route('admin.households.index'));

        $response->assertOk();
        /** @var LengthAwarePaginator $households */
        $households = $response->viewData('households');
        $this->assertInstanceOf(LengthAwarePaginator::class, $households);
        $this->assertSame(50, $households->perPage());
        $this->assertSame(55, $households->total());
        $this->assertCount(50, $households->items());

        // Test page 2
        $responsePage2 = $this->actingAs($this->admin)->get(route('admin.households.index', ['page' => 2]));
        $responsePage2->assertOk();
        $householdsPage2 = $responsePage2->viewData('households');
        $this->assertCount(5, $householdsPage2->items());
    }

    public function test_resident_management_displays_50_records_per_page(): void
    {
        $household = Household::create([
            'household_id'   => 'HH-TEST-RES-1',
            'household_code' => 'HH-TEST-RES-1',
            'household_name' => 'Target Household',
            'address_id'     => $this->address->address_id,
            'created_by'     => $this->admin->user_id,
        ]);

        for ($i = 1; $i <= 52; $i++) {
            Member::create([
                'member_id'    => sprintf('HM-%04d', $i),
                'household_id' => $household->household_id,
                'first_name'   => 'Resident',
                'last_name'    => sprintf('Person%02d', $i),
                'birth_date'   => '1990-01-01',
                'sex'          => 'M',
            ]);
        }

        $response = $this->actingAs($this->admin)
            ->get(route('admin.residents.index', ['household_id' => $household->household_id]));

        $response->assertOk();
        /** @var LengthAwarePaginator $residents */
        $residents = $response->viewData('residents');
        $this->assertInstanceOf(LengthAwarePaginator::class, $residents);
        $this->assertSame(50, $residents->perPage());
        $this->assertSame(52, $residents->total());
        $this->assertCount(50, $residents->items());

        // Test page 2
        $responsePage2 = $this->actingAs($this->admin)
            ->get(route('admin.residents.index', ['household_id' => $household->household_id, 'page' => 2]));
        $responsePage2->assertOk();
        $residentsPage2 = $responsePage2->viewData('residents');
        $this->assertCount(2, $residentsPage2->items());
    }

    public function test_account_management_displays_50_records_per_page(): void
    {
        $role = Role::firstOrCreate(['role_key' => 'encoder'], ['name' => 'Encoder']);

        for ($i = 1; $i <= 55; $i++) {
            User::create([
                'name'                 => "Encoder User {$i}",
                'email'                => "encoder_{$i}@safetrack.test",
                'username'             => "encoder_{$i}",
                'password'             => Hash::make('secret'),
                'role_id'              => $role->role_id,
                'is_active'            => true,
                'must_change_password' => false,
            ]);
        }

        $response = $this->actingAs($this->admin)->get(route('admin.accounts.index'));

        $response->assertOk();
        /** @var LengthAwarePaginator $users */
        $users = $response->viewData('users');
        $this->assertInstanceOf(LengthAwarePaginator::class, $users);
        $this->assertSame(50, $users->perPage());
        $this->assertGreaterThanOrEqual(56, $users->total());
        $this->assertCount(50, $users->items());

        // Test page 2
        $responsePage2 = $this->actingAs($this->admin)->get(route('admin.accounts.index', ['page' => 2]));
        $responsePage2->assertOk();
        $usersPage2 = $responsePage2->viewData('users');
        $this->assertGreaterThanOrEqual(6, count($usersPage2->items()));
    }

    public function test_csv_import_history_displays_50_records_per_page(): void
    {
        $dataSource = \App\Models\DataSource::create([
            'type'        => 'csv',
            'uploaded_by' => $this->admin->user_id,
        ]);

        for ($i = 1; $i <= 53; $i++) {
            CsvUpload::create([
                'data_source_id'     => $dataSource->id,
                'file_name'          => "import_file_{$i}.csv",
                'total_records'      => 10,
                'successful_records' => 10,
                'failed_records'     => 0,
            ]);
        }

        $response = $this->actingAs($this->admin)->get(route('admin.csv-import.index'));

        $response->assertOk();
        /** @var LengthAwarePaginator $uploads */
        $uploads = $response->viewData('uploads');
        $this->assertInstanceOf(LengthAwarePaginator::class, $uploads);
        $this->assertSame(50, $uploads->perPage());
        $this->assertSame(53, $uploads->total());
        $this->assertCount(50, $uploads->items());

        // Test page 2
        $responsePage2 = $this->actingAs($this->admin)->get(route('admin.csv-import.index', ['page' => 2]));
        $responsePage2->assertOk();
        $uploadsPage2 = $responsePage2->viewData('uploads');
        $this->assertCount(3, $uploadsPage2->items());
    }

    public function test_external_reports_paginates_unpaginated_upstream_at_50_per_page_with_controls(): void
    {
        $mockRecords = [];
        for ($i = 1; $i <= 75; $i++) {
            $mockRecords[] = [
                'incident_reference' => sprintf('EV-2026-%03d', $i),
                'center'             => ['name' => "Center {$i}"],
                'evacuated_count'    => $i * 2,
            ];
        }

        config(['services.evatrack.api_url' => 'https://evatrack.test/api/reports']);
        Http::fake([
            'https://evatrack.test/api/reports*' => Http::response([
                'data' => $mockRecords,
            ], 200),
        ]);

        // 1. Visit Page 1
        $response = $this->actingAs($this->admin)->get(route('admin.reports.evacuation', ['status' => 'active']));

        $response->assertOk();
        $response->assertSee('Evacuation Reports (75)');
        $response->assertSee('EV-2026-001');
        $response->assertSee('EV-2026-050');
        $response->assertDontSee('EV-2026-051'); // Not on page 1

        // Pagination indicators & navigation
        $response->assertSee('Showing');
        $response->assertSee('1');
        $response->assertSee('50');
        $response->assertSee('75');
        $response->assertSee('Page 1 of 2');

        // Navigation links preserve query string
        $response->assertSee('status=active');
        $response->assertSee('page=2');

        // 2. Visit Page 2
        $responsePage2 = $this->actingAs($this->admin)->get(route('admin.reports.evacuation', ['status' => 'active', 'page' => 2]));
        $responsePage2->assertOk();
        $responsePage2->assertSee('EV-2026-051');
        $responsePage2->assertSee('EV-2026-075');
        $responsePage2->assertDontSee('EV-2026-001'); // Not on page 2
        $responsePage2->assertSee('Showing');
        $responsePage2->assertSee('51');
        $responsePage2->assertSee('75');
        $responsePage2->assertSee('Page 2 of 2');
        $responsePage2->assertSee('page=1');
    }

    public function test_external_reports_uses_api_server_side_pagination_metadata(): void
    {
        $mockPage1Records = [];
        for ($i = 1; $i <= 50; $i++) {
            $mockPage1Records[] = [
                'mission_reference' => sprintf('RQ-SERVER-%03d', $i),
                'incident'          => 'Flood response',
                'rescued_count'     => 5,
            ];
        }

        config(['services.resqperations.api_url' => 'https://resqperations.test/api/reports']);
        Http::fake([
            'https://resqperations.test/api/reports*' => Http::response([
                'reports'      => $mockPage1Records,
                'total'        => 120,
                'current_page' => 1,
                'per_page'     => 50,
            ], 200),
        ]);

        $response = $this->actingAs($this->admin)->get(route('admin.reports.rescue'));

        $response->assertOk();
        $response->assertSee('Rescue Operations Reports (120)');
        $response->assertSee('RQ-SERVER-001');
        $response->assertSee('Showing');
        $response->assertSee('1');
        $response->assertSee('50');
        $response->assertSee('120');
        $response->assertSee('Page 1 of 3');
    }

    public function test_external_reports_handles_empty_results_cleanly(): void
    {
        config(['services.evatrack.api_url' => 'https://evatrack.test/api/reports']);
        Http::fake([
            'https://evatrack.test/api/reports*' => Http::response([
                'data' => [],
            ], 200),
        ]);

        $response = $this->actingAs($this->admin)->get(route('admin.reports.evacuation', ['status' => 'nonexistent']));

        $response->assertOk();
        $response->assertSee('No reports found');
        $response->assertSee('No external report records are available for the selected filters.');
    }
}
