<?php

namespace Tests\Feature;

use Carbon\CarbonImmutable;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Laravel\Sanctum\Sanctum;
use Tests\Support\MakesTeamData;
use Tests\TestCase;

class DashboardWidgetsTest extends TestCase
{
    use MakesTeamData;
    use RefreshDatabase;

    /**
     * Exercises the Postgres-specific SQL (date_trunc/to_char) so a dialect
     * regression is caught.
     */
    public function test_widget_endpoints_respond_with_data_arrays(): void
    {
        $now = CarbonImmutable::parse('2026-06-15 12:00:00');
        $this->travelTo($now);

        $team = $this->makeTeam();
        $manager = $this->makeManager($team);
        $this->makeActivity($manager, $now->subDays(3), 'session');
        $this->makeAssessment($manager, 80, $now->subDays(3));
        Sanctum::actingAs($manager);

        foreach (['activity', 'skills', 'completion', 'trending', 'fleet'] as $endpoint) {
            $this->getJson("/api/v1/dashboard/{$endpoint}?period=this_month")
                ->assertOk()
                ->assertJsonStructure(['data']);
        }
    }

    public function test_overdue_items_produce_a_high_severity_insight(): void
    {
        $now = CarbonImmutable::parse('2026-06-15 12:00:00');
        $this->travelTo($now);

        $team = $this->makeTeam();
        $manager = $this->makeManager($team);

        // 10 overdue enrolments crosses the "high" severity threshold.
        for ($i = 0; $i < 10; $i++) {
            $this->makeEnrollment($manager, ['due_date' => $now->subDays(5), 'completed_at' => null]);
        }

        Sanctum::actingAs($manager);

        $insights = $this->getJson('/api/v1/dashboard/insights?period=this_month')->assertOk()->json('data');
        $overdue = collect($insights)->firstWhere('id', 'overdue-items');

        $this->assertNotNull($overdue);
        $this->assertSame('high', $overdue['severity']);
        $this->assertArrayHasKey('rows', $overdue['detail']);
        $this->assertNotEmpty($overdue['detail']['rows']);
    }
}
