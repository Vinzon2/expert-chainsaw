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
use Illuminate\Support\Facades\Hash;
use Tests\TestCase;

class ExternalHouseholdApiTest extends TestCase
{
    use RefreshDatabase;

    private User $admin;
    private string $apiKey;
    private Household $household;
    private Sitio $sitio;

    protected function setUp(): void
    {
        parent::setUp();

        // 1. Roles and admin user
        $role = Role::create(['name' => 'Captain', 'role_key' => 'admin']);
        $this->admin = User::create([
            'name'                 => 'Admin Captain',
            'email'                => 'admin@example.test',
            'username'             => 'admin_captain',
            'password'             => Hash::make('password123'),
            'role_id'              => $role->role_id,
            'must_change_password' => false,
            'is_active'            => true,
        ]);

        // 2. Generate API Key as admin would via TokenController
        $tokenResult = $this->admin->createToken('EvaTrack System');
        $this->apiKey = $tokenResult->plainTextToken;

        // 3. Setup test geography and household
        $region = Region::create(['name' => 'Region VII']);
        $province = Province::create(['region_id' => $region->region_id, 'name' => 'Cebu']);
        $city = City::create(['province_id' => $province->province_id, 'name' => 'Cebu City']);
        $barangay = Barangay::create(['city_id' => $city->city_id, 'name' => 'Mambaling']);
        $this->sitio = Sitio::create(['barangay_id' => $barangay->barangay_id, 'name' => 'Sitio Alaska']);

        $address = Address::create([
            'barangay_id' => $barangay->barangay_id,
            'sitio_id'    => $this->sitio->sitio_id,
            'purok_sitio' => 'Sitio Alaska',
            'street'      => 'Alaska Beach Street',
        ]);

        $this->household = Household::create([
            'household_code' => 'HH-MAMB-101',
            'household_name' => 'Santos Family',
            'address_id'     => $address->address_id,
            'contact_number' => '09181234567',
            'created_by'     => $this->admin->user_id,
        ]);

        Member::create([
            'household_id'      => $this->household->household_id,
            'first_name'        => 'Juan',
            'last_name'         => 'Santos',
            'birth_date'        => '1980-01-01',
            'sex'               => 'M',
            'is_household_head' => true,
            'relation'          => 'Head',
        ]);
    }

    public function test_external_household_endpoint_rejects_unauthenticated_requests(): void
    {
        $response = $this->getJson('/api/external/households');

        $response->assertStatus(401)
                 ->assertJsonPath('status', 'error')
                 ->assertJsonFragment(['code' => 401]);
    }

    public function test_external_household_endpoint_rejects_bearer_token_and_requests_api_key(): void
    {
        // When client sends Authorization: Bearer <token>
        $response = $this->withHeader('Authorization', "Bearer {$this->apiKey}")
                         ->getJson('/api/external/households');

        $response->assertStatus(401)
                 ->assertJsonPath('status', 'error');

        $this->assertStringContainsString('API Bearer authentication is not supported', $response->json('message'));
        $this->assertStringContainsString('X-API-KEY', $response->json('message'));
    }

    public function test_external_household_endpoint_rejects_invalid_api_key(): void
    {
        $response = $this->withHeader('X-API-KEY', 'invalid-key-value-99999')
                         ->getJson('/api/external/households');

        $response->assertStatus(401)
                 ->assertJsonPath('status', 'error')
                 ->assertJsonPath('message', 'Invalid or expired API Key. Access denied.');
    }

    public function test_external_household_endpoint_succeeds_with_valid_x_api_key_header(): void
    {
        $response = $this->withHeader('X-API-KEY', $this->apiKey)
                         ->getJson('/api/external/households');

        $response->assertStatus(200)
                 ->assertJsonPath('status', 'success')
                 ->assertJsonPath('client', 'EvaTrack System')
                 ->assertJsonPath('data.0.household_id', $this->household->household_id)
                 ->assertJsonPath('data.0.household_name', 'Santos Family')
                 ->assertJsonPath('data.0.location.sitio_name', 'Sitio Alaska');
    }

    public function test_external_single_household_lookup_with_api_key(): void
    {
        $response = $this->withHeader('X-API-KEY', $this->apiKey)
                         ->getJson("/api/external/households/{$this->household->household_id}");

        $response->assertStatus(200)
                 ->assertJsonPath('status', 'success')
                 ->assertJsonPath('data.household_id', $this->household->household_id)
                 ->assertJsonPath('data.household_name', 'Santos Family');
    }

    public function test_external_sitios_and_members_endpoints_with_api_key(): void
    {
        // Sitios
        $responseSitios = $this->withHeader('X-API-KEY', $this->apiKey)
                               ->getJson('/api/external/sitios');

        $responseSitios->assertStatus(200)
                       ->assertJsonPath('status', 'success')
                       ->assertJsonPath('data.0.sitio_name', 'Sitio Alaska');

        // Members
        $responseMembers = $this->withHeader('X-API-KEY', $this->apiKey)
                                ->getJson('/api/external/members');

        $responseMembers->assertStatus(200)
                        ->assertJsonPath('status', 'success')
                        ->assertJsonPath('data.0.full_name', 'Juan Santos');
    }

    public function test_external_household_endpoint_accepts_query_parameter_api_key(): void
    {
        $response = $this->getJson("/api/external/households?api_key={$this->apiKey}");

        $response->assertStatus(200)
                 ->assertJsonPath('status', 'success')
                 ->assertJsonPath('data.0.household_id', $this->household->household_id);
    }

    public function test_revoked_api_key_is_rejected(): void
    {
        // Revoke token by deleting from personal_access_tokens
        \Illuminate\Support\Facades\DB::table('personal_access_tokens')->truncate();

        $response = $this->withHeader('X-API-KEY', $this->apiKey)
                         ->getJson('/api/external/households');

        $response->assertStatus(401)
                 ->assertJsonPath('status', 'error')
                 ->assertJsonPath('message', 'Invalid or expired API Key. Access denied.');
    }
}
