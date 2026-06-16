<?php

namespace Tests\Feature;

use Carbon\CarbonImmutable;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Laravel\Sanctum\Sanctum;
use Tests\Support\MakesTeamData;
use Tests\TestCase;

/**
 * Regression tests for the half-open [start, end) window convention: a row
 * stamped exactly at the current window start (= previous window end) belongs
 * to the current window only, and a row stamped exactly at the window end
 * ("now") is excluded.
 */
class PeriodBoundaryTest extends TestCase
{
    use MakesTeamData;
    use RefreshDatabase;

    public function test_a_row_at_the_window_start_counts_in_the_current_window_only(): void
    {
        $now = CarbonImmutable::parse('2026-06-15 12:00:00');
        $windowStart = CarbonImmutable::parse('2026-06-01 00:00:00');

        // Create at the boundary instant so created_at, completed_at and
        // occurred_at all sit exactly on currentStart (= previousEnd).
        $this->travelTo($windowStart);
        $team = $this->makeTeam();
        $manager = $this->makeManager($team);
        $this->makeEnrollment($manager, ['completion_pct' => 100, 'completed_at' => $windowStart]);
        $this->makeActivity($manager, $windowStart);

        $this->travelTo($now);
        Sanctum::actingAs($manager);

        $kpis = $this->getJson('/api/v1/dashboard/kpis?period=this_month')->assertOk()->json('kpis');

        $avg = collect($kpis)->firstWhere('key', 'avg_completion');
        $this->assertEquals(100, $avg['value']);
        $this->assertEquals(0, $avg['previous']);

        $active = collect($kpis)->firstWhere('key', 'active_learners');
        $this->assertSame(1, $active['value']);
        $this->assertSame(0, $active['previous']);

        // The boundary completion appears in the completion series as well.
        $data = $this->getJson('/api/v1/dashboard/completion?period=this_month')->assertOk()->json('data');
        $this->assertSame(1, array_sum(array_column($data, 'human')));
        $this->assertSame('2026-06-01', $data[0]['week']);
    }

    public function test_activity_at_the_window_end_is_excluded(): void
    {
        $now = CarbonImmutable::parse('2026-06-15 12:00:00');
        $this->travelTo($now);

        $team = $this->makeTeam();
        $manager = $this->makeManager($team);
        // occurred_at == currentEnd ("now"): outside the half-open window.
        $this->makeActivity($manager, $now);

        Sanctum::actingAs($manager);

        $kpis = $this->getJson('/api/v1/dashboard/kpis?period=this_month')->assertOk()->json('kpis');
        $active = collect($kpis)->firstWhere('key', 'active_learners');

        $this->assertSame(0, $active['value']);
    }
}
