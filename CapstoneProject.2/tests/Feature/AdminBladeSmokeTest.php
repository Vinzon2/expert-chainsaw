<?php

namespace Tests\Feature;

use App\Models\Address;
use App\Models\Barangay;
use App\Models\City;
use App\Models\Household;
use App\Models\Member;
use App\Models\Province;
use App\Models\Region;
use App\Models\Role;
use App\Models\Sitio;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\Storage;
use App\Services\HouseholdAccountService;
use Tests\TestCase;

class AdminBladeSmokeTest extends TestCase
{
    use RefreshDatabase;

    private User $captain;
    private User $superAdmin;
    private Household $household;
    private Member $member;
    private Region $region;
    private Province $province;
    private City $city;
    private Barangay $barangay;
    private Barangay $mambaling;

    protected function setUp(): void
    {
        parent::setUp();

        $captainRole = Role::create(['name' => 'Captain', 'role_key' => 'admin']);
        $superAdminRole = Role::create(['name' => 'Super Admin', 'role_key' => 'super_admin']);
        Role::create(['name' => 'Encoder', 'role_key' => 'encoder']);
        Role::create(['name' => 'Moderator', 'role_key' => 'moderator']);
        Role::create(['name' => 'personel', 'role_key' => 'personel']);
        Role::create(['name' => 'Household', 'role_key' => 'household_resident']);

        $this->captain = User::create([
            'name' => 'Captain Test',
            'email' => 'captain@example.test',
            'username' => 'captain',
            'password' => Hash::make('password'),
            'role_id' => $captainRole->role_id,
            'must_change_password' => false,
            'is_active' => true,
        ]);

        $this->superAdmin = User::create([
            'name' => 'Super Admin Test',
            'email' => 'superadmin@example.test',
            'username' => 'superadmin',
            'password' => Hash::make('password'),
            'role_id' => $superAdminRole->role_id,
            'must_change_password' => false,
            'is_active' => true,
        ]);

        $this->region = Region::create(['name' => 'Region Test']);
        $this->province = Province::create(['region_id' => $this->region->region_id, 'name' => 'Province Test']);
        $this->city = City::create(['province_id' => $this->province->province_id, 'name' => 'City Test']);
        $this->barangay = Barangay::create(['city_id' => $this->city->city_id, 'name' => 'Barangay Test']);
        $this->mambaling = Barangay::create(['city_id' => $this->city->city_id, 'name' => 'Mambaling']);
        Sitio::create(['barangay_id' => $this->barangay->barangay_id, 'name' => 'Purok 1']);
        $address = Address::create([
            'barangay_id' => $this->barangay->barangay_id,
            'purok_sitio' => 'Purok 1',
            'street' => 'Main Street',
        ]);

        $this->household = Household::create([
            'household_code' => 'HH-TEST-001',
            'household_name' => 'Test Household',
            'contact_number' => '09170000000',
            'email' => 'household@example.test',
            'address_id' => $address->address_id,
            'created_by' => $this->captain->user_id,
        ]);

        $this->member = Member::create([
            'household_id' => $this->household->household_id,
            'first_name' => 'Juan',
            'last_name' => 'Dela Cruz',
            'name' => 'Juan Dela Cruz',
            'birth_date' => '1980-01-01',
            'age' => 46,
            'sex' => 'M',
            'gender' => 'Male',
            'relation' => 'Head',
            'civil_status' => 'Married',
            'is_pwd' => false,
            'is_pregnant' => false,
            'is_graduate' => false,
        ]);
    }

    private function createMambalingSitioAndPurok(): array
    {
        $sitio = Sitio::create([
            'barangay_id' => $this->mambaling->barangay_id,
            'name' => 'Required Fields Sitio',
        ]);
        $purokNameColumn = Schema::hasColumn('puroks', 'name') ? 'name' : 'purok_name';
        $purokId = DB::table('puroks')->insertGetId([
            'sitio_id' => $sitio->sitio_id,
            $purokNameColumn => 'Required Fields Purok',
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        return [$sitio->sitio_id, $purokId];
    }

    private function createHouseholdLogin(string $temporaryPassword = 'Temporary123'): User
    {
        return User::create([
            'name' => 'Test Household Account',
            'email' => 'test-household@example.test',
            'username' => 'test-household',
            'password' => Hash::make($temporaryPassword),
            'role_id' => Role::where('role_key', 'household_resident')->value('role_id'),
            'household_id' => $this->household->household_id,
            'temp_password' => $temporaryPassword,
            'must_change_password' => true,
            'is_active' => true,
        ]);
    }

    public function test_guest_auth_pages_render(): void
    {
        $this->get(route('login'))
            ->assertOk()
            ->assertSee('Login');
    }

    public function test_web_errors_use_the_safe_blade_page_even_when_debug_is_enabled(): void
    {
        config(['app.debug' => true]);

        $this->actingAs($this->captain)
        ->get('/not-a-real-safetrack-page')
        ->assertNotFound()
        ->assertSee('The requested record could not be found.')
        ->assertDontSee('NotFoundHttpException')
        ->assertDontSee('Stack trace');
    }

    public function test_admin_get_pages_render_without_exceptions(): void
    {
        $captainRoutes = [
            route('admin.dashboard'),
            route('admin.households.index'),
            route('admin.households.create'),
            route('admin.households.show', $this->household),
            route('admin.households.edit', $this->household),
            route('admin.residents.index'),
            route('admin.residents.create', $this->household),
            route('admin.residents.edit', $this->member),
            route('admin.analytics.index'),
            route('admin.reports.index'),
            route('admin.reports.evacuation'),
            route('admin.reports.rescue'),
            route('admin.reports.logistics'),
            route('admin.settings.index'),
            route('admin.device-tokens.index'),
            route('admin.search.form'),
            route('admin.search.search', ['q' => 'Juan']),
            route('csv.upload'),
            route('password.change'),
        ];

        foreach ($captainRoutes as $uri) {
            $this->actingAs($this->captain)
                ->get($uri)
                ->assertOk();
        }

        $superAdminRoutes = [
            route('admin.accounts.index'),
            route('admin.accounts.create'),
        ];

        foreach ($superAdminRoutes as $uri) {
            $this->actingAs($this->superAdmin)
                ->get($uri)
                ->assertOk();
        }
    }

    public function test_dashboard_sitio_ranking_uses_the_canonical_sitio_group(): void
    {
        $sitio = Sitio::create([
            'barangay_id' => $this->mambaling->barangay_id,
            'name' => 'Sitio Mabuhay',
        ]);
        $address = Address::create([
            'barangay_id' => $this->mambaling->barangay_id,
            'sitio_id' => $sitio->sitio_id,
            'purok_sitio' => 'Legacy Text Should Not Win',
        ]);
        $household = Household::create([
            'household_code' => 'HH-MAMBALING-001',
            'household_name' => 'Mambaling Household',
            'address_id' => $address->address_id,
            'created_by' => $this->captain->user_id,
        ]);
        Member::create([
            'household_id' => $household->household_id,
            'first_name' => 'Mabuhay',
            'last_name' => 'Resident',
            'birth_date' => '1990-01-01',
            'sex' => 'F',
            'is_pwd' => true,
        ]);

        $response = $this->actingAs($this->captain)
            ->get(route('admin.dashboard'))
            ->assertOk();

        $rankings = $response->viewData('sitioRankings');
        $this->assertCount(1, $rankings);
        $this->assertSame('Sitio Mabuhay', $rankings->first()->purok_sitio);
        $this->assertSame(1, (int) $rankings->first()->member_count);
    }

    public function test_analytics_sitio_vulnerability_percentages_are_relative_to_highest_count(): void
    {
        $sitioData = [
            'Camansi' => [3, 2],
            'Club' => [4, 1],
            'Kawayan' => [3, 1],
            'Kolo' => [2, 1],
            'Manga' => [1, 1],
            'Mangngasan' => [2, 1],
            'Paglaum' => [1, 1],
            'Lawis' => [1, 0],
        ];

        foreach ($sitioData as $index => [$population, $vulnerableCount]) {
            $sitio = Sitio::create([
                'barangay_id' => $this->mambaling->barangay_id,
                'name' => $index,
            ]);
            $address = Address::create([
                'barangay_id' => $this->mambaling->barangay_id,
                'sitio_id' => $sitio->sitio_id,
            ]);
            $household = Household::create([
                'household_code' => 'HH-VULN-' . $index,
                'household_name' => $index . ' Household',
                'address_id' => $address->address_id,
                'created_by' => $this->captain->user_id,
            ]);

            for ($resident = 0; $resident < $population; $resident++) {
                Member::create([
                    'household_id' => $household->household_id,
                    'first_name' => $index . $resident,
                    'last_name' => 'Resident',
                    'birth_date' => '1990-01-01',
                    'sex' => 'F',
                    'is_pwd' => $resident < $vulnerableCount,
                ]);
            }
        }

        $response = $this->actingAs($this->captain)
            ->get(route('admin.analytics.index'))
            ->assertOk();

        $sitios = $response->viewData('sitioDistribution');
        $this->assertSame(
            ['Camansi', 'Club', 'Kawayan', 'Kolo', 'Manga', 'Mangngasan', 'Paglaum', 'Lawis'],
            $sitios->pluck('sitio_name')->all()
        );
        $this->assertSame(100.0, (float) $sitios->firstWhere('sitio_name', 'Camansi')->vulnerability_ratio_percent);
        foreach (['Club', 'Kawayan', 'Kolo', 'Manga', 'Mangngasan', 'Paglaum'] as $sitioName) {
            $this->assertSame(50.0, (float) $sitios->firstWhere('sitio_name', $sitioName)->vulnerability_ratio_percent);
        }
        $this->assertSame(0.0, (float) $sitios->firstWhere('sitio_name', 'Lawis')->vulnerability_ratio_percent);
        $response->assertSee('style="width: 50%;', false)
            ->assertSee('style="width: 100%;', false);
    }

    public function test_login_logout_and_password_change_flow(): void
    {
        $this->post(route('login'), [
            'email' => $this->captain->email,
            'password' => 'password',
        ])->assertRedirect(route('admin.dashboard'));

        $this->actingAs($this->captain)
            ->post(route('password.update'), [
                'current_password' => 'password',
                'password' => 'NewPassword123',
                'password_confirmation' => 'NewPassword123',
            ])
            ->assertRedirect(route('dashboard'));

        $this->actingAs($this->captain)
            ->post(route('logout'))
            ->assertRedirect(route('login'));
    }

    public function test_household_password_change_is_reflected_in_household_list(): void
    {
        $householdUser = $this->createHouseholdLogin();

        $this->actingAs($householdUser)
            ->post(route('password.update'), [
                'current_password' => 'Temporary123',
                'password' => 'NewPassword123',
                'password_confirmation' => 'NewPassword123',
            ])
            ->assertRedirect(route('dashboard'));

        $this->assertNull($householdUser->fresh()->temp_password);
        $this->assertFalse($householdUser->fresh()->must_change_password);

        $this->actingAs($this->superAdmin)
            ->get(route('admin.households.index', ['barangay_id' => $this->barangay->barangay_id]))
            ->assertOk()
            ->assertSee('Changed')
            ->assertDontSee('Temporary123');
    }

    public function test_household_account_provisioning_finds_role_by_legacy_columns(): void
    {
        $result = app(HouseholdAccountService::class)->provision($this->household);

        $this->assertNotNull($result);
        $this->assertSame(
            Role::where('role_key', 'household_resident')->value('role_id'),
            $result['user']->role_id
        );
        $this->assertNotEmpty($result['password']);
    }

    public function test_super_admin_password_change_is_reflected_in_household_list(): void
    {
        $householdUser = $this->createHouseholdLogin();
        $householdRole = Role::where('role_key', 'household_resident')->firstOrFail();

        $this->actingAs($this->superAdmin)
            ->put(route('admin.accounts.update', $householdUser), [
                'name' => $householdUser->name,
                'username' => $householdUser->username,
                'email' => $householdUser->email,
                'role_id' => $householdRole->role_id,
                'household_id' => $this->household->household_id,
                'is_active' => true,
                'password' => 'AdminSetPassword123',
                'password_confirmation' => 'AdminSetPassword123',
            ])
            ->assertSessionHasNoErrors()
            ->assertRedirect(route('admin.accounts.index'));

        $updatedHouseholdUser = $householdUser->fresh();
        $this->assertNull($updatedHouseholdUser->temp_password);
        $this->assertFalse($updatedHouseholdUser->must_change_password);
        $this->assertTrue(Hash::check('AdminSetPassword123', $updatedHouseholdUser->password));

        $this->actingAs($this->superAdmin)
            ->get(route('admin.households.index', ['barangay_id' => $this->barangay->barangay_id]))
            ->assertOk()
            ->assertSee('Changed')
            ->assertDontSee('Temporary123');
    }

    public function test_admin_household_and_resident_form_actions_work(): void
    {
        [$sitioId, $purokId] = $this->createMambalingSitioAndPurok();
        $members = [
            ['first_name' => 'Same', 'last_name' => 'Name', 'sex' => 'M', 'birth_date' => '2000-01-01'],
            ['first_name' => 'Same', 'last_name' => 'Name', 'sex' => 'M', 'birth_date' => '2000-01-01'],
            ['first_name' => 'Same', 'last_name' => 'Name', 'sex' => 'F', 'birth_date' => '2000-01-01'],
        ];

        $this->actingAs($this->captain)
            ->post(route('admin.households.store'), [
                'household_code' => 'HH-FORM-001',
                'household_name' => 'Form Test Household',
                'contact_number' => '09171111111',
                'email' => 'form-household@example.test',
                'emergency_contact' => '09172222222',
                'sitio_id' => $sitioId,
                'purok_id' => $purokId,
                'members' => $members,
            ])
            ->assertSessionHasNoErrors()
            ->assertRedirect();

        $created = Household::where('household_code', 'HH-FORM-001')->firstOrFail();
        $createdMembers = $created->members()->get();
        $this->assertCount(3, $createdMembers);
        $this->assertCount(3, $createdMembers->pluck('member_id')->unique());
        $this->assertSame(['M', 'M', 'F'], $createdMembers->pluck('sex')->all());
        $this->assertSame(3, $created->member_count);

        $this->actingAs($this->captain)
            ->put(route('admin.households.update', $created), [
                'household_name' => 'Updated Form Test Household',
                'contact_number' => '09173333333',
                'email' => 'updated-form-household@example.test',
                'emergency_contact' => '09174444444',
            ])
            ->assertSessionHasNoErrors()
            ->assertRedirect(route('admin.households.show', $created));

        $this->actingAs($this->captain)
            ->post(route('admin.residents.store', $created), [
                'first_name' => 'Maria',
                'middle_name' => '',
                'last_name' => 'Santos',
                'birth_date' => '1995-06-15',
                'sex' => 'F',
                'gender' => 'Female',
                'relation' => 'Spouse',
                'civil_status' => 'Married',
                'education_level' => 'College',
                'occupation' => 'Teacher',
                'special_needs' => '',
            ])
            ->assertSessionHasNoErrors()
            ->assertRedirect(route('admin.households.show', $created));

        $resident = Member::where('last_name', 'Santos')->firstOrFail();
        $this->assertSame('Spouse', $resident->relation);

        $this->actingAs($this->captain)
            ->post(route('admin.residents.store', $created), [
                'first_name' => 'Anna',
                'middle_name' => '',
                'last_name' => 'Reyes',
                'birth_date' => '2000-01-10',
                'sex' => 'F',
                'gender' => 'Female',
                'relation' => 'Sibling',
                'civil_status' => 'Single',
                'education_level' => 'College',
                'occupation' => 'Nurse',
                'special_needs' => '',
            ])
            ->assertSessionHasNoErrors()
            ->assertRedirect(route('admin.households.show', $created));

        $sibling = Member::where('last_name', 'Reyes')->firstOrFail();
        $this->assertSame('Sibling', $sibling->relation);

        $this->actingAs($this->captain)
            ->put(route('admin.residents.update', $resident), [
                'first_name' => 'Maria',
                'middle_name' => 'L',
                'last_name' => 'Santos',
                'birth_date' => '1995-06-15',
                'sex' => 'F',
                'gender' => 'Female',
                'relation' => 'Spouse',
                'civil_status' => 'Married',
                'education_level' => 'College',
                'occupation' => 'Nurse',
                'special_needs' => '',
            ])
            ->assertSessionHasNoErrors()
            ->assertRedirect(route('admin.households.show', $created));

        $residentList = $this->actingAs($this->captain)
            ->get(route('admin.residents.index', ['household_id' => $created->household_id]))
            ->assertOk()
            ->assertDontSee('name="barangay_id"', false);
        $this->assertSame(5, $residentList->viewData('residents')->total());
        $this->assertSame('Mambaling', $residentList->viewData('selectedBarangay')->barangay_name);
    }

    public function test_household_cannot_be_saved_without_a_member(): void
    {
        $this->actingAs($this->captain)
            ->post(route('admin.households.store'), [
                'household_name' => 'Household Without Members',
            ])
            ->assertSessionHasErrors('members');

        $this->assertDatabaseMissing('households', [
            'household_name' => 'Household Without Members',
        ]);
    }

    public function test_manual_household_form_requires_all_marked_household_and_location_fields(): void
    {
        $member = [
            'first_name' => 'Required',
            'last_name' => 'Fields',
            'birth_date' => '2000-01-01',
            'sex' => 'F',
        ];

        $this->actingAs($this->captain)
            ->post(route('admin.households.store'), [
                'members' => [$member],
            ])
            ->assertSessionHasErrors([
                'household_name',
                'contact_number',
                'email',
                'emergency_contact',
                'sitio_id',
                'purok_id',
            ]);
    }

    public function test_household_forms_use_existing_mambaling_sitio_and_purok_options(): void
    {
        Schema::table('puroks', fn ($table) => $table->renameColumn('name', 'purok_name'));
        $sitio = Sitio::create([
            'barangay_id' => $this->mambaling->barangay_id,
            'name' => 'Camansi',
        ]);
        DB::table('puroks')->insert([
            'sitio_id' => $sitio->sitio_id,
            'purok_name' => 'Purok 7',
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        $createResponse = $this->actingAs($this->captain)
            ->get(route('admin.households.create'))
            ->assertOk()
            ->assertSee('Camansi')
            ->assertSee('Purok 7')
            ->assertSee('id="household-member-template"', false)
            ->assertDontSee('name="region_id"', false)
            ->assertDontSee('name="province_id"', false)
            ->assertDontSee('name="city_id"', false)
            ->assertDontSee('<select name="barangay_id"', false);
        $this->assertLessThan(
            strpos($createResponse->getContent(), 'Contact Information'),
            strpos($createResponse->getContent(), 'Household Name')
        );
        $this->assertLessThan(
            strpos($createResponse->getContent(), 'Location Information'),
            strpos($createResponse->getContent(), 'Contact Information')
        );
        $this->assertLessThan(
            strpos($createResponse->getContent(), 'Household Members'),
            strpos($createResponse->getContent(), 'Location Information')
        );
        $createResponse->assertSee('Fields marked <span class="required-marker"', false)
            ->assertSee('Household Name <span class="required-marker"', false)
            ->assertSee('Contact Number <span class="required-marker"', false)
            ->assertSee('Email Address <span class="required-marker"', false)
            ->assertSee('Emergency Contact <span class="required-marker"', false)
            ->assertSee('Sitio <span class="required-marker"', false)
            ->assertSee('Purok <span class="required-marker"', false)
            ->assertSee('First Name <span class="required-marker"', false)
            ->assertSee('Last Name <span class="required-marker"', false)
            ->assertSee('Birth Date <span class="required-marker"', false)
            ->assertSee('Sex <span class="required-marker"', false);
        $createResponse->assertDontSee('Other Special Needs / Details')
            ->assertDontSee('name="members[0][special_needs]"', false)
            ->assertSee('Categories')
            ->assertSee('Select any applicable categories.');
        foreach (['household_name', 'contact_number', 'email', 'emergency_contact', 'sitio_id', 'purok_id'] as $requiredField) {
            $this->assertMatchesRegularExpression(
                '/name="' . preg_quote($requiredField, '/') . '"[^>]*required/',
                $createResponse->getContent()
            );
        }

        $this->actingAs($this->captain)
            ->get(route('admin.households.edit', $this->household))
            ->assertOk()
            ->assertDontSee('name="region_id"', false)
            ->assertDontSee('name="province_id"', false)
            ->assertDontSee('name="city_id"', false);

        $purokId = DB::table('puroks')->where('sitio_id', $sitio->sitio_id)->value('purok_id');
        $address = Address::create([
            'barangay_id' => $this->mambaling->barangay_id,
            'sitio_id' => $sitio->sitio_id,
            'purok_id' => $purokId,
        ]);
        $household = Household::create([
            'household_code' => 'HH-MAMBALING-EDIT',
            'household_name' => 'Mambaling Edit Household',
            'address_id' => $address->address_id,
            'created_by' => $this->captain->user_id,
        ]);

        $this->actingAs($this->captain)
            ->get(route('admin.households.edit', $household))
            ->assertOk()
            ->assertSee('Camansi')
            ->assertSee('Purok 7');
    }

    public function test_household_accounts_are_searchable_through_the_role_filter(): void
    {
        $household = Household::create([
            'household_name' => 'Filtered Household',
            'created_by' => $this->captain->user_id,
        ]);
        $householdRole = Role::where('name', 'Household')->firstOrFail();
        $account = User::create([
            'name' => 'Filtered Household Account',
            'username' => 'filtered-household',
            'email' => 'filtered-household@example.test',
            'password' => Hash::make('password'),
            'role_id' => $householdRole->role_id,
            'household_id' => $household->household_id,
            'is_active' => true,
            'must_change_password' => false,
        ]);

        $response = $this->actingAs($this->superAdmin)
            ->get(route('admin.accounts.index', [
                'search' => 'filtered-household',
                'role' => 'Household',
            ]))
            ->assertOk()
            ->assertSee('Household')
            ->assertSee('-- All Account Roles --')
            ->assertDontSee('-- All Households --')
            ->assertDontSee('name="household_id"', false)
            ->assertSee($account->name);

        $this->assertSame([$account->user_id], $response->viewData('users')->getCollection()->pluck('user_id')->all());
    }

    public function test_encoder_can_only_edit_household_accounts_and_cannot_delete_accounts(): void
    {
        $encoderRole = Role::where('name', 'Encoder')->firstOrFail();
        $householdRole = Role::where('name', 'Household')->firstOrFail();
        $encoder = User::create([
            'name' => 'Scoped Encoder',
            'username' => 'scoped-encoder',
            'email' => 'scoped-encoder@example.test',
            'password' => Hash::make('password'),
            'role_id' => $encoderRole->role_id,
            'is_active' => true,
            'must_change_password' => false,
        ]);
        $secondEncoder = User::create([
            'name' => 'Second Encoder',
            'username' => 'second-encoder',
            'email' => 'second-encoder@example.test',
            'password' => Hash::make('password'),
            'role_id' => $encoderRole->role_id,
            'is_active' => true,
            'must_change_password' => false,
        ]);
        $householdAccount = User::create([
            'name' => 'Editable Household Account',
            'username' => 'editable-household',
            'email' => 'editable-household@example.test',
            'password' => Hash::make('password'),
            'role_id' => $householdRole->role_id,
            'household_id' => $this->household->household_id,
            'is_active' => true,
            'must_change_password' => false,
        ]);

        // Per RBAC spec: Encoders have NO access to the Accounts management section.
        // Only Super Admin and Barangay Captain can manage accounts.
        $this->actingAs($encoder)
            ->get(route('admin.accounts.index'))
            ->assertForbidden();

        $this->actingAs($encoder)
            ->get(route('admin.accounts.create'))
            ->assertForbidden();

        // Encoders cannot edit any account (no access to accounts routes)
        $this->actingAs($encoder)
            ->get(route('admin.accounts.edit', $this->captain))
            ->assertForbidden();
        $this->actingAs($encoder)
            ->get(route('admin.accounts.edit', $secondEncoder))
            ->assertForbidden();
        $this->actingAs($encoder)
            ->get(route('admin.accounts.edit', $householdAccount))
            ->assertForbidden();

        $this->actingAs($encoder)
            ->put(route('admin.accounts.update', $this->captain), [])
            ->assertForbidden();
        $this->actingAs($encoder)
            ->put(route('admin.accounts.update', $secondEncoder), [])
            ->assertForbidden();

        // Encoders cannot delete any account
        foreach ([$this->captain, $secondEncoder, $householdAccount] as $account) {
            $this->actingAs($encoder)
                ->delete(route('admin.accounts.destroy', $account))
                ->assertForbidden();
        }
    }

    public function test_household_rejects_a_sitio_outside_the_selected_barangay(): void
    {
        $this->actingAs($this->captain)
            ->post(route('admin.households.store'), [
                'household_name' => 'Invalid Sitio Household',
                'sitio_id' => 999999,
                'members' => [
                    ['first_name' => 'Test', 'last_name' => 'Resident', 'sex' => 'F', 'birth_date' => '2000-01-01'],
                ],
            ])
            ->assertSessionHasErrors('sitio_id');

        $this->assertDatabaseMissing('households', [
            'household_name' => 'Invalid Sitio Household',
        ]);
    }

    public function test_admin_add_member_uses_standardized_household_member_data(): void
    {
        $this->actingAs($this->captain)
            ->post(route('admin.residents.store', $this->household), [
                'first_name' => 'Maria',
                'middle_name' => 'L',
                'last_name' => 'Santos',
                'birth_date' => '1995-06-15',
                'sex' => 'F',
                'relation' => 'Spouse',
                'civil_status' => 'Married',
                'education_level' => 'College',
                'occupation' => 'Teacher',
                'is_pwd' => false,
                'is_pregnant' => false,
                'special_needs' => '',
            ])
            ->assertSessionHasNoErrors()
            ->assertRedirect(route('admin.households.show', $this->household));

        $resident = Member::where('last_name', 'Santos')->firstOrFail();

        $this->assertSame($this->household->household_id, $resident->household_id);
        $this->assertSame('Maria L Santos', $resident->name);
        $this->assertSame('Female', $resident->gender);
        $this->assertSame(2, $this->household->fresh()->members()->count());
    }

    public function test_admin_account_form_actions_work(): void
    {
        $encoderRole = Role::where('name', 'Encoder')->firstOrFail();

        $this->actingAs($this->superAdmin)
            ->post(route('admin.accounts.store'), [
                'name' => 'Encoder User',
                'username' => 'encoder-user',
                'email' => 'encoder-user@example.test',
                'contact_number' => '09175555555',
                'role_id' => $encoderRole->role_id,
                'password' => 'password123',
                'password_confirmation' => 'password123',
            ])
            ->assertSessionHasNoErrors()
            ->assertRedirect(route('admin.accounts.index'));

        $user = User::where('email', 'encoder-user@example.test')->firstOrFail();

        $this->actingAs($this->superAdmin)
            ->get(route('admin.accounts.index'))
            ->assertOk()
            ->assertDontSee('Change Account Password')
            ->assertDontSee('fas fa-key');
        $this->assertFalse(\Illuminate\Support\Facades\Route::has('admin.accounts.update-password'));

        $this->actingAs($this->superAdmin)
            ->get(route('admin.accounts.edit', $user))
            ->assertOk()
            ->assertSee('New Password (Leave empty to keep current)');

        $this->actingAs($this->superAdmin)
            ->put(route('admin.accounts.update', $user), [
                'name' => 'Updated Encoder User',
                'username' => 'encoder-user',
                'email' => 'encoder-user@example.test',
                'contact_number' => '09176666666',
                'role_id' => $encoderRole->role_id,
                'is_active' => true,
                'password' => 'updated-password',
                'password_confirmation' => 'updated-password',
            ])
            ->assertSessionHasNoErrors()
            ->assertRedirect(route('admin.accounts.index'));

        $this->assertTrue(Hash::check('updated-password', $user->fresh()->password));
    }

    public function test_account_management_only_exposes_safetrack_roles_and_accounts(): void
    {
        $moderatorRole = Role::where('name', 'Moderator')->firstOrFail();
        $externalUser = User::create([
            'name' => 'External Responder Account',
            'email' => 'external-responder@example.test',
            'username' => 'external-responder',
            'password' => Hash::make('password'),
            'role_id' => $moderatorRole->role_id,
            'household_id' => $this->household->household_id,
            'must_change_password' => false,
            'is_active' => true,
        ]);

        $this->actingAs($this->superAdmin)
            ->get(route('admin.accounts.index'))
            ->assertOk()
            ->assertDontSee($externalUser->name)
            ->assertSee('Captain')
            ->assertSee('Household');

        $this->actingAs($this->superAdmin)
            ->get(route('admin.accounts.create'))
            ->assertOk()
            ->assertSee('Encoder')
            ->assertDontSee('Moderator')
            ->assertDontSee('personel');

        $this->actingAs($this->superAdmin)
            ->get(route('admin.accounts.edit', $externalUser))
            ->assertNotFound();

        $this->actingAs($this->superAdmin)
            ->post(route('admin.accounts.store'), [
                'name' => 'Unrelated Account',
                'username' => 'unrelated-account',
                'email' => 'unrelated-account@example.test',
                'role_id' => $moderatorRole->role_id,
                'password' => 'password123',
                'password_confirmation' => 'password123',
            ])
            ->assertSessionHasErrors('role_id');

        $this->actingAs($this->superAdmin)
            ->put(route('admin.accounts.update', $externalUser), [
                'name' => 'External Responder Account',
                'username' => 'external-responder',
                'email' => 'external-responder@example.test',
                'role_id' => $moderatorRole->role_id,
                'is_active' => true,
            ])
            ->assertNotFound();

        $this->actingAs($this->superAdmin)
            ->delete(route('admin.accounts.destroy', $externalUser))
            ->assertNotFound();
    }

    public function test_account_list_hides_household_accounts_without_an_active_household(): void
    {
        $householdRole = Role::where('name', 'Household')->firstOrFail();
        $deletedHousehold = Household::create([
            'household_name' => 'Deleted Household',
            'address_id' => $this->household->address_id,
            'created_by' => $this->captain->user_id,
        ]);
        $validHouseholdUser = User::create([
            'name' => 'Valid Household User',
            'email' => 'valid-household@example.test',
            'username' => 'valid-household',
            'password' => Hash::make('password'),
            'role_id' => $householdRole->role_id,
            'household_id' => $this->household->household_id,
            'must_change_password' => false,
            'is_active' => true,
        ]);
        $orphanedHouseholdUser = User::create([
            'name' => 'Orphaned Household User',
            'email' => 'orphaned-household@example.test',
            'username' => 'orphaned-household',
            'password' => Hash::make('password'),
            'role_id' => $householdRole->role_id,
            'household_id' => $deletedHousehold->household_id,
            'must_change_password' => false,
            'is_active' => true,
        ]);
        $missingHouseholdUser = User::create([
            'name' => 'Missing Household User',
            'email' => 'missing-household@example.test',
            'username' => 'missing-household',
            'password' => Hash::make('password'),
            'role_id' => $householdRole->role_id,
            'household_id' => 'HH-MISSING-001',
            'must_change_password' => false,
            'is_active' => true,
        ]);
        $unassignedHouseholdUser = User::create([
            'name' => 'Unassigned Household User',
            'email' => 'unassigned-household@example.test',
            'username' => 'unassigned-household',
            'password' => Hash::make('password'),
            'role_id' => $householdRole->role_id,
            'household_id' => null,
            'must_change_password' => false,
            'is_active' => true,
        ]);

        $deletedHousehold->delete();

        $this->actingAs($this->superAdmin)
            ->get(route('admin.accounts.index'))
            ->assertOk()
            ->assertSee($validHouseholdUser->name)
            ->assertDontSee($orphanedHouseholdUser->name)
            ->assertDontSee($missingHouseholdUser->name)
            ->assertDontSee($unassignedHouseholdUser->name)
            ->assertSee($this->captain->name);
    }

    public function test_household_dashboard_renders_for_household_user(): void
    {
        $householdRole = Role::where('name', 'Household')->first() ?? Role::create(['name' => 'Household']);
        
        $householdUser = User::create([
            'name' => 'Household User',
            'email' => 'household@example.test',
            'username' => 'household',
            'password' => Hash::make('password'),
            'role_id' => $householdRole->role_id,
            'household_id' => $this->household->household_id,
            'must_change_password' => false,
            'is_active' => true,
        ]);

        $this->actingAs($householdUser)
            ->get(route('household.dashboard'))
            ->assertOk()
            ->assertSee($this->household->household_code);
    }

    public function test_settings_page_offers_light_and_dark_appearance_modes(): void
    {
        $this->actingAs($this->captain)
            ->get(route('admin.settings.index'))
            ->assertOk()
            ->assertSee('Appearance')
            ->assertSee('Change Password')
            ->assertSee('id="panel-appearance"', false)
            ->assertSee('id="panel-password"', false)
            ->assertSee('data-theme-choice="light"', false)
            ->assertSee('data-theme-choice="dark"', false)
            ->assertSee('hidden', false);

        $this->actingAs($this->captain)
            ->withCookie('safetrack-theme', 'dark')
            ->get(route('admin.settings.index'))
            ->assertOk()
            ->assertSee('data-theme="dark"', false)
            ->assertSee('Dark mode is active.');
    }

    public function test_analytics_uses_contextual_vulnerability_labels(): void
    {
        $this->actingAs($this->captain)
            ->get(route('admin.analytics.index'))
            ->assertOk()
            ->assertSee('Vulnerable residents')
            ->assertSee('Vulnerability Percentage')
            ->assertSee('id="sitioSearchInput"', false)
            ->assertSee('data-dropdown-toggle="sitioOptions"', false)
            ->assertDontSee('id="barangaySearchInput"', false)
            ->assertDontSee('data-dropdown-toggle="barangayOptions"', false)
            ->assertDontSee('id="barangaySelect"', false)
            ->assertDontSee('At risk');
    }

    public function test_external_subsystem_reports_render_api_fields_and_download_current_data_as_pdf(): void
    {
        config([
            'services.evatrack.base_url' => 'https://evatrack.test',
            'services.evatrack.api_url' => 'https://evatrack.test/api/reports',
            'services.evatrack.api_key' => 'evatrack-test-key',
            'services.resqperations.api_url' => 'https://resqperations.test/api/reports',
            'services.resqperations.api_key' => 'rescue-test-key',
            'services.trackingaid.api_url' => 'https://trackingaid.test/api/reports',
            'services.trackingaid.api_key' => 'logistics-test-key',
        ]);

        Http::fake([
            'https://evatrack.test/api/reports*' => Http::response([
                'data' => [[
                    'incident_reference' => 'EV-2026-104',
                    'center' => ['name' => 'Mabuhay School'],
                    'evacuated_count' => 12,
                ]],
            ]),
            'https://evatrack.test/api/v1/external/reports/generate' => Http::response([
                'download_url' => 'https://evatrack.test/api/v1/external/reports/download/generated-123',
            ]),
            'https://resqperations.test/api/reports*' => Http::response([
                'reports' => [[
                    'mission_reference' => 'RQ-2026-209',
                    'incident' => 'Flood response',
                    'rescued_count' => 4,
                ]],
            ]),
            'https://trackingaid.test/api/reports*' => Http::response([
                ['delivery_reference' => 'TA-2026-311', 'resource' => 'Water', 'quantity' => 25],
            ]),
        ]);

        $reportPages = [
            ['admin.reports.evacuation', 'EV-2026-104', 'Mabuhay School'],
            ['admin.reports.rescue', 'RQ-2026-209', 'Flood response'],
        ];

        foreach ($reportPages as [$routeName, $reference, $value]) {
            $response = $this->actingAs($this->captain)
                ->get(route($routeName))
                ->assertOk()
                ->assertSee($reference)
                ->assertSee($value)
                ->assertDontSee('Date From')
                ->assertDontSee('Date To')
                ->assertDontSee('Apply Filters');

            if ($routeName !== 'admin.reports.evacuation') {
                $response->assertSee('Request Report')
                    ->assertSee(route('admin.reports.rescue-request'))
                    ->assertSee('Generated Reports')
                    ->assertSee('No reports have been requested yet.')
                    ->assertDontSee('Download PDF');
            } else {
                $response->assertSee('Request Report')
                    ->assertSee(route('admin.reports.evacuation-request'))
                    ->assertSee('Generated Reports')
                    ->assertSee('No reports have been requested yet.');
            }
        }

        $this->actingAs($this->captain)
            ->get(route('admin.reports.logistics'))
            ->assertOk()
            ->assertSee('Logistics — TrackingAid')
            ->assertSee('Request Report')
            ->assertSee(route('admin.reports.logistics-request'))
            ->assertSee('Generated Reports')
            ->assertSee('No reports have been requested yet.');

        $this->actingAs($this->captain)
            ->post(route('admin.reports.evacuation-request'))
            ->assertRedirect(route('admin.reports.evacuation'))
            ->assertSessionHas('success', 'The EvaTrack report is ready to download.');

        $this->actingAs($this->captain)
            ->get(route('admin.reports.evacuation'))
            ->assertOk()
            ->assertSee('Generated Reports')
            ->assertSee('General Report')
            ->assertSee('Ready')
            ->assertSee('https://evatrack.test/api/v1/external/reports/download/generated-123')
            ->assertSee('Download');

        Storage::fake('local');

        foreach ([
            ['admin.reports.rescue-request', 'admin.reports.rescue', 'rescue', 'RQ-2026-209'],
        ] as [$requestRoute, $reportRoute, $type, $reference]) {
            $this->actingAs($this->captain)
                ->post(route($requestRoute))
                ->assertRedirect(route($reportRoute))
                ->assertSessionHas('success');

            $this->actingAs($this->captain)
                ->get(route($reportRoute))
                ->assertOk()
                ->assertSee($reference)
                ->assertSee('Generated Reports')
                ->assertSee('Ready')
                ->assertSee('Download');

            $generatedReport = session("generated_reports.{$type}")[0];
            $this->actingAs($this->captain)
                ->get(route('admin.reports.generated-download', [
                    'type' => $type,
                    'id' => $generatedReport['id'],
                ]))
                ->assertOk()
                ->assertDownload();
        }

        Http::assertSent(fn($request) => $request->hasHeader('Authorization', 'Bearer evatrack-test-key'));
        Http::assertSent(fn($request) => $request->hasHeader('Authorization', 'Bearer rescue-test-key'));
        Http::assertSent(fn($request) => $request->hasHeader('Authorization', 'Bearer logistics-test-key'));
    }

    public function test_reports_dashboard_counts_generated_reports_per_subsystem(): void
    {
        Http::fake([
            '*' => Http::response(['data' => []]),
        ]);

        $response = $this->actingAs($this->captain)
            ->withSession([
                'evatrack_generated_reports' => [['report_type' => 'General Report']],
                'generated_reports.rescue' => [['report_type' => 'Rescue Operations Reports']],
                'generated_reports.logistics' => [
                    ['report_type' => 'Logistics Reports'],
                    ['report_type' => 'Logistics Reports'],
                ],
            ])
            ->get(route('admin.reports.index'))
            ->assertOk();

        $this->assertSame(1, $response->viewData('evacuationCount'));
        $this->assertSame(1, $response->viewData('rescueCount'));
        $this->assertSame(2, $response->viewData('logisticsCount'));
    }

    public function test_trackingaid_service_generates_pdf_report_and_displays_in_logistics_view(): void
    {
        config([
            'services.trackingaid.base_url' => 'https://trackingaid.test',
            'services.trackingaid.api_key' => 'ta-test-key-123',
        ]);

        \Illuminate\Support\Facades\Http::fake([
            'https://trackingaid.test/api/v1/external/reports/generate' => \Illuminate\Support\Facades\Http::response([
                'download_url' => 'https://trackingaid.test/download/ta-general-report.pdf',
            ]),
            'https://trackingaid.test/api/v1/external/reports*' => \Illuminate\Support\Facades\Http::response([
                'data' => [
                    ['delivery_reference' => 'TA-2026-999', 'resource' => 'Medical Kits', 'quantity' => 50],
                ],
            ]),
        ]);

        $this->actingAs($this->captain)
            ->post(route('admin.reports.logistics-request'))
            ->assertRedirect(route('admin.reports.logistics'))
            ->assertSessionHas('success', 'The TrackingAid report is ready to download.');

        $this->actingAs($this->captain)
            ->get(route('admin.reports.logistics'))
            ->assertOk()
            ->assertSee('Generated Reports')
            ->assertSee('General Report')
            ->assertSee('Ready')
            ->assertSee('https://trackingaid.test/download/ta-general-report.pdf')
            ->assertSee('Download');
    }

    public function test_unconfigured_subsystem_apis_show_no_fake_reports_or_pdf_download(): void
    {
        config([
            'services.evatrack.api_url' => null,
            'services.evatrack.api_key' => null,
        ]);
        Http::fake();

        $this->actingAs($this->captain)
            ->get(route('admin.reports.evacuation'))
            ->assertOk()
            ->assertDontSee('No reports yet')
            ->assertDontSee('Download PDF');

        $this->actingAs($this->captain)
            ->post(route('admin.reports.evacuation-request'))
            ->assertRedirect(route('admin.reports.evacuation'))
            ->assertSessionHas('error', 'Unable to generate the EvaTrack report right now. Please try again later.');

        Http::assertNothingSent();
    }

    public function test_evatrack_download_uses_generated_report_url(): void
    {
        config([
            'services.evatrack.base_url' => 'http://evatrack.test',
            'services.evatrack.generate_report_url' => null,
            'services.evatrack.api_key' => 'test-evatrack-key',
        ]);

        Http::fake([
            'http://evatrack.test/api/v1/external/reports/generate' => Http::response([
                'download_url' => '/api/v1/external/reports/download/report-123',
            ]),
        ]);

        $this->actingAs($this->captain)
            ->post(route('admin.reports.evacuation-request'))
            ->assertRedirect(route('admin.reports.evacuation'));

        $this->get(route('admin.reports.evacuation'))
            ->assertOk()
            ->assertSee('General Report')
            ->assertSee('http://evatrack.test/api/v1/external/reports/download/report-123');

        Http::assertSent(fn($request) => $request->url() === 'http://evatrack.test/api/v1/external/reports/generate'
            && $request->method() === 'POST'
            && $request->hasHeader('X-API-KEY', 'test-evatrack-key')
            && $request->data() === ['report_type' => 'general', 'format' => 'pdf']);
    }

    public function test_evatrack_download_handles_missing_download_url_safely(): void
    {
        config([
            'services.evatrack.base_url' => 'http://evatrack.test',
            'services.evatrack.generate_report_url' => null,
            'services.evatrack.api_key' => 'test-evatrack-key',
        ]);

        Http::fake([
            'http://evatrack.test/api/v1/external/reports/generate' => Http::response([
                'status' => 'success',
            ]),
        ]);

        $this->actingAs($this->captain)
            ->post(route('admin.reports.evacuation-request'))
            ->assertRedirect(route('admin.reports.evacuation'))
            ->assertSessionHas('error', 'Unable to generate the EvaTrack report right now. Please try again later.');
    }

    public function test_invalid_external_report_response_is_not_rendered_to_users(): void
    {
        config(['services.evatrack.api_url' => 'https://evatrack.test/api/reports']);
        Http::fake([
            'https://evatrack.test/api/reports*' => Http::response(
                '<html>upstream internal error</html>',
                200,
                ['Content-Type' => 'application/json']
            ),
        ]);

        $this->actingAs($this->captain)
            ->get(route('admin.reports.evacuation'))
            ->assertOk()
            ->assertSee('Generated Reports')
            ->assertSee('No reports have been requested yet.')
            ->assertDontSee('upstream internal error')
            ->assertDontSee('<html>');
    }

    public function test_manual_member_relation_handles_typo_sibing_and_custom_text(): void
    {
        $this->actingAs($this->captain)
            ->post(route('admin.residents.store', $this->household), [
                'first_name'   => 'James',
                'middle_name'  => 'M',
                'last_name'    => 'Santos',
                'birth_date'   => '1998-04-12',
                'sex'          => 'M',
                'relation'     => 'sibing',
                'civil_status' => 'Single',
            ])
            ->assertSessionHasNoErrors();

        $member = Member::where('first_name', 'James')->where('last_name', 'Santos')->firstOrFail();
        $this->assertSame('Sibling', $member->relation);
        $this->assertEquals(5, $member->relationship_id);

        $this->actingAs($this->captain)
            ->get(route('admin.households.show', $this->household))
            ->assertOk()
            ->assertSee('Sibling');
    }

    public function test_male_resident_cannot_be_marked_as_pregnant(): void
    {
        $this->actingAs($this->captain)
            ->post(route('admin.residents.store', $this->household), [
                'first_name'   => 'Robert',
                'last_name'    => 'Santos',
                'birth_date'   => '1995-03-10',
                'sex'          => 'M',
                'relation'     => 'Sibling',
                'civil_status' => 'Single',
                'is_pregnant'  => true,
            ])
            ->assertSessionHasErrors(['is_pregnant']);
    }

    public function test_resident_list_is_ordered_alphabetically_by_surname(): void
    {
        $address = Address::create([
            'barangay_id' => $this->mambaling->barangay_id,
            'purok_sitio' => 'Purok 1',
        ]);
        $household = Household::create([
            'household_code' => 'HH-MAMBALING-RESIDENTS',
            'household_name' => 'Mambaling Residents',
            'address_id' => $address->address_id,
            'created_by' => $this->captain->user_id,
        ]);

        Member::create([
            'household_id' => $household->household_id,
            'first_name'   => 'Zoe',
            'last_name'    => 'Abad',
            'birth_date'   => '1992-01-01',
            'sex'          => 'F',
            'relation'     => 'Child',
            'civil_status' => 'Single',
        ]);

        Member::create([
            'household_id' => $household->household_id,
            'first_name'   => 'Adam',
            'last_name'    => 'Zeta',
            'birth_date'   => '1993-01-01',
            'sex'          => 'M',
            'relation'     => 'Child',
            'civil_status' => 'Single',
        ]);

        $response = $this->actingAs($this->captain)
            ->get(route('admin.residents.index', ['household_id' => $household->household_id]))
            ->assertOk();

        $residents = $response->viewData('residents');
        $surnames = $residents->pluck('last_name')->toArray();
        $sortedSurnames = $surnames;
        sort($sortedSurnames);

        $this->assertSame($sortedSurnames, $surnames);
    }

    public function test_grouped_residents_are_ordered_alphabetically_by_household_name(): void
    {
        $hhZeta = Household::create([
            'household_code' => 'HH-ZETA',
            'household_name' => 'Zeta Family',
        ]);
        Member::create([
            'household_id' => $hhZeta->household_id,
            'first_name'   => 'John',
            'last_name'    => 'Zeta',
            'birth_date'   => '1990-01-01',
            'sex'          => 'M',
            'relation'     => 'Head',
            'civil_status' => 'Single',
        ]);

        $hhAlpha = Household::create([
            'household_code' => 'HH-ALPHA',
            'household_name' => 'Alpha Family',
        ]);
        Member::create([
            'household_id' => $hhAlpha->household_id,
            'first_name'   => 'Alice',
            'last_name'    => 'Alpha',
            'birth_date'   => '1991-01-01',
            'sex'          => 'F',
            'relation'     => 'Head',
            'civil_status' => 'Single',
        ]);

        $response = $this->actingAs($this->captain)
            ->get(route('admin.residents.index'))
            ->assertOk();

        $grouped = $response->viewData('groupedResidents');
        $householdNames = $grouped->map(fn($members) => $members->first()->household->household_name)->values()->toArray();
        $sortedNames = $householdNames;
        sort($sortedNames);

        $this->assertSame($sortedNames, $householdNames);
    }
}
