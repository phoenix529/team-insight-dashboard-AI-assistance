<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\Support\MakesTeamData;
use Tests\TestCase;

class AuthTest extends TestCase
{
    use MakesTeamData;
    use RefreshDatabase;

    public function test_manager_can_log_in_and_receive_a_token(): void
    {
        $team = $this->makeTeam();
        $this->makeManager($team, ['email' => 'boss@example.com']);

        $response = $this->postJson('/api/v1/auth/login', [
            'email' => 'boss@example.com',
            'password' => 'password',
        ]);

        $response->assertOk()
            ->assertJsonStructure(['token', 'user' => ['id', 'name', 'email', 'role', 'team_id', 'team']])
            ->assertJsonPath('user.role', 'manager');
    }

    public function test_login_fails_with_wrong_password(): void
    {
        $team = $this->makeTeam();
        $this->makeManager($team, ['email' => 'boss@example.com']);

        $this->postJson('/api/v1/auth/login', [
            'email' => 'boss@example.com',
            'password' => 'wrong-password',
        ])->assertStatus(422);
    }

    public function test_non_manager_cannot_log_in(): void
    {
        $team = $this->makeTeam();
        $this->makeMember($team, ['email' => 'member@example.com']);

        $this->postJson('/api/v1/auth/login', [
            'email' => 'member@example.com',
            'password' => 'password',
        ])->assertStatus(422);
    }

    public function test_dashboard_requires_authentication(): void
    {
        $this->getJson('/api/v1/dashboard/kpis')->assertUnauthorized();
    }

    public function test_me_returns_the_authenticated_user_and_logout_revokes_the_token(): void
    {
        $team = $this->makeTeam();
        $manager = $this->makeManager($team);

        // Use a real token so we can prove logout revokes it.
        $token = $manager->createToken('test')->plainTextToken;
        $auth = ['Authorization' => "Bearer {$token}"];

        $this->getJson('/api/v1/auth/me', $auth)
            ->assertOk()
            ->assertJsonPath('user.id', $manager->id);

        $this->postJson('/api/v1/auth/logout', [], $auth)->assertOk();

        $this->assertDatabaseCount('personal_access_tokens', 0);

        // The guard caches the user in-process. Reset it, like a fresh
        // per-request process would, so the revoked token is re-checked.
        $this->app['auth']->forgetGuards();
        $this->getJson('/api/v1/auth/me', $auth)->assertUnauthorized();
    }

    public function test_login_payload_is_validated(): void
    {
        $this->postJson('/api/v1/auth/login', ['email' => 'not-an-email'])
            ->assertStatus(422)
            ->assertJsonValidationErrors(['email', 'password']);
    }
}
