<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\Support\MakesTeamData;
use Tests\TestCase;

class ManagerMiddlewareTest extends TestCase
{
    use MakesTeamData;
    use RefreshDatabase;

    public function test_a_member_with_a_valid_token_is_forbidden_from_manager_endpoints_but_can_log_out(): void
    {
        $team = $this->makeTeam();
        $member = $this->makeMember($team);

        // A real token, e.g. issued before the user was demoted from manager.
        $token = $member->createToken('test')->plainTextToken;
        $auth = ['Authorization' => "Bearer {$token}"];

        $this->getJson('/api/v1/dashboard/kpis', $auth)->assertForbidden();
        $this->getJson('/api/v1/preferences', $auth)->assertForbidden();

        // Identity and revocation still work, so the member is not locked in.
        $this->getJson('/api/v1/auth/me', $auth)
            ->assertOk()
            ->assertJsonPath('user.id', $member->id);

        $this->postJson('/api/v1/auth/logout', [], $auth)->assertOk();
        $this->assertDatabaseCount('personal_access_tokens', 0);
    }
}
