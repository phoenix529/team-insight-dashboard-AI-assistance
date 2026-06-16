<?php

namespace Tests\Feature;

use Carbon\CarbonImmutable;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Laravel\Sanctum\Sanctum;
use Tests\Support\MakesTeamData;
use Tests\TestCase;

class TeamScopingTest extends TestCase
{
    use MakesTeamData;
    use RefreshDatabase;

    public function test_fleet_only_returns_the_managers_own_team(): void
    {
        $teamA = $this->makeTeam('Alpha');
        $managerA = $this->makeManager($teamA, ['name' => 'Manager A']);
        $this->makeMember($teamA, ['name' => 'Alpha Member']);
        $this->makeAgent($teamA, ['name' => 'Alpha Agent']);

        $teamB = $this->makeTeam('Beta');
        $this->makeManager($teamB, ['name' => 'Manager B']);
        $this->makeMember($teamB, ['name' => 'Beta Member']);
        $this->makeAgent($teamB, ['name' => 'Beta Agent']);

        Sanctum::actingAs($managerA);

        $data = $this->getJson('/api/v1/dashboard/fleet')->assertOk()->json('data');
        $names = array_column($data, 'name');

        // Team A: manager + 1 member (humans) + 1 agent.
        $this->assertContains('Manager A', $names);
        $this->assertContains('Alpha Member', $names);
        $this->assertContains('Alpha Agent', $names);

        // Nothing from team B may leak.
        $this->assertNotContains('Manager B', $names);
        $this->assertNotContains('Beta Member', $names);
        $this->assertNotContains('Beta Agent', $names);
    }

    public function test_kpis_count_only_the_managers_own_team(): void
    {
        $now = CarbonImmutable::parse('2026-06-15 12:00:00');
        $this->travelTo($now);

        $teamA = $this->makeTeam('Alpha');
        $managerA = $this->makeManager($teamA);
        $memberA = $this->makeMember($teamA);
        // Two distinct active learners in team A this month.
        $this->makeActivity($managerA, $now->subDays(2));
        $this->makeActivity($memberA, $now->subDays(1));

        // Team B activity must not be counted.
        $teamB = $this->makeTeam('Beta');
        $memberB = $this->makeMember($teamB);
        $this->makeActivity($memberB, $now->subDays(1));

        Sanctum::actingAs($managerA);

        $kpis = $this->getJson('/api/v1/dashboard/kpis?period=this_month')->assertOk()->json('kpis');
        $active = collect($kpis)->firstWhere('key', 'active_learners');

        $this->assertSame(2, $active['value']);
    }
}
