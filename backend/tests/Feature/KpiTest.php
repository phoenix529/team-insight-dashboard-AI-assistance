<?php

namespace Tests\Feature;

use App\Models\User;
use Carbon\CarbonImmutable;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Laravel\Sanctum\Sanctum;
use Tests\Support\MakesTeamData;
use Tests\TestCase;

class KpiTest extends TestCase
{
    use MakesTeamData;
    use RefreshDatabase;

    private function actingManager(): User
    {
        $team = $this->makeTeam();
        $manager = $this->makeManager($team);
        Sanctum::actingAs($manager);

        return $manager;
    }

    public function test_returns_six_kpis_with_expected_keys(): void
    {
        $this->actingManager();

        $kpis = $this->getJson('/api/v1/dashboard/kpis?period=this_month')->assertOk()->json('kpis');

        $this->assertCount(6, $kpis);
        $this->assertEqualsCanonicalizing(
            ['active_learners', 'avg_completion', 'skills_assessed', 'ai_tasks_done', 'avg_time_course', 'overdue_items'],
            array_column($kpis, 'key'),
        );
    }

    public function test_overdue_going_up_is_flagged_bad(): void
    {
        $now = CarbonImmutable::parse('2026-06-15 12:00:00');
        $this->travelTo($now);

        $manager = $this->actingManager();
        // Due mid-month and not completed: overdue now, but not at the start of the month.
        $this->makeEnrollment($manager, ['due_date' => $now->subDays(3), 'completed_at' => null]);

        $kpis = $this->getJson('/api/v1/dashboard/kpis?period=this_month')->assertOk()->json('kpis');
        $overdue = collect($kpis)->firstWhere('key', 'overdue_items');

        $this->assertSame(1, $overdue['value']);
        $this->assertSame(0, $overdue['previous']);
        $this->assertSame('up', $overdue['delta']['direction']);
        $this->assertSame('bad', $overdue['delta']['sentiment']); // up is bad for overdue
        $this->assertSame('New', $overdue['delta']['display']);
    }

    public function test_metric_with_no_data_in_either_period_shows_em_dash(): void
    {
        $this->actingManager();

        $kpis = $this->getJson('/api/v1/dashboard/kpis?period=this_month')->assertOk()->json('kpis');
        $skills = collect($kpis)->firstWhere('key', 'skills_assessed');

        $this->assertSame(0, $skills['value']);
        $this->assertSame(0, $skills['previous']);
        $this->assertSame('—', $skills['delta']['display']);
        $this->assertSame('flat', $skills['delta']['direction']);
        $this->assertSame('neutral', $skills['delta']['sentiment']);
    }

    public function test_custom_period_requires_start_and_end(): void
    {
        $this->actingManager();

        $this->getJson('/api/v1/dashboard/kpis?period=custom')
            ->assertStatus(422)
            ->assertJsonValidationErrors(['start', 'end']);
    }

    public function test_custom_period_rejects_an_end_before_the_start(): void
    {
        $this->actingManager();

        $this->getJson('/api/v1/dashboard/kpis?period=custom&start=2026-02-01&end=2026-01-01')
            ->assertStatus(422)
            ->assertJsonValidationErrors(['end']);
    }

    public function test_ai_tasks_done_counts_only_own_team_completions_in_the_window(): void
    {
        $now = CarbonImmutable::parse('2026-06-15 12:00:00');
        $this->travelTo($now);

        $team = $this->makeTeam();
        $manager = $this->makeManager($team);
        $agent = $this->makeAgent($team);

        // Two completions inside the window...
        $this->makeAgentTask($agent, 'completed', $now->subDays(3));
        $this->makeAgentTask($agent, 'completed', $now->subDays(4));
        // ...one still pending, and one completed in the previous period.
        $this->makeAgentTask($agent, 'pending', null);
        $this->makeAgentTask($agent, 'completed', $now->subDays(20));

        // Another team's completed task must not be counted.
        $otherAgent = $this->makeAgent($this->makeTeam('Beta'));
        $this->makeAgentTask($otherAgent, 'completed', $now->subDays(3));

        Sanctum::actingAs($manager);

        $kpis = $this->getJson('/api/v1/dashboard/kpis?period=this_month')->assertOk()->json('kpis');
        $aiTasks = collect($kpis)->firstWhere('key', 'ai_tasks_done');

        $this->assertSame(2, $aiTasks['value']);
        $this->assertSame(1, $aiTasks['previous']);

        // The completion widget's "ai" series reflects the same two tasks.
        $data = $this->getJson('/api/v1/dashboard/completion?period=this_month')->assertOk()->json('data');
        $this->assertSame(2, array_sum(array_column($data, 'ai')));
    }

    public function test_avg_time_per_course_trims_the_slowest_outlier(): void
    {
        $now = CarbonImmutable::parse('2026-06-15 12:00:00');
        $this->travelTo($now);

        $manager = $this->actingManager();

        // 99 typical completions plus one 500h runaway session.
        for ($i = 0; $i < 99; $i++) {
            $this->makeEnrollment($manager, ['hours_spent' => 10, 'completed_at' => $now->subDays(3)]);
        }
        $this->makeEnrollment($manager, ['hours_spent' => 500, 'completed_at' => $now->subDays(3)]);

        $kpis = $this->getJson('/api/v1/dashboard/kpis?period=this_month')->assertOk()->json('kpis');
        $avgTime = collect($kpis)->firstWhere('key', 'avg_time_course');

        // ceil(100 * 0.99) = 99 entries kept: the outlier is dropped, so the
        // average is 10h rather than the untrimmed 14.9h.
        $this->assertEquals(10, $avgTime['value']);
    }

    public function test_avg_time_per_course_reports_small_samples_untrimmed(): void
    {
        $now = CarbonImmutable::parse('2026-06-15 12:00:00');
        $this->travelTo($now);

        $manager = $this->actingManager();

        $this->makeEnrollment($manager, ['hours_spent' => 10, 'completed_at' => $now->subDays(3)]);
        $this->makeEnrollment($manager, ['hours_spent' => 20, 'completed_at' => $now->subDays(2)]);

        $kpis = $this->getJson('/api/v1/dashboard/kpis?period=this_month')->assertOk()->json('kpis');
        $avgTime = collect($kpis)->firstWhere('key', 'avg_time_course');

        // ceil(2 * 0.99) = 2 entries kept: both completions count, so the
        // average is the true 15h rather than 10h with the slowest dropped.
        $this->assertEquals(15.0, $avgTime['value']);
    }

    public function test_an_item_due_today_is_not_yet_overdue(): void
    {
        $now = CarbonImmutable::parse('2026-06-15 12:00:00');
        $this->travelTo($now);

        $manager = $this->actingManager();
        $this->makeEnrollment($manager, ['due_date' => $now, 'completed_at' => null]);
        $this->makeEnrollment($manager, ['due_date' => $now->subDay(), 'completed_at' => null]);

        $kpis = $this->getJson('/api/v1/dashboard/kpis?period=this_month')->assertOk()->json('kpis');
        $overdue = collect($kpis)->firstWhere('key', 'overdue_items');

        // due_date is a DATE: the item due today still has the day to run,
        // so only yesterday's item is overdue.
        $this->assertSame(1, $overdue['value']);

        // The overdue insight applies the same boundary.
        $insights = $this->getJson('/api/v1/dashboard/insights?period=this_month')->assertOk()->json('data');
        $insight = collect($insights)->firstWhere('id', 'overdue-items');

        $this->assertSame('1 learning items are overdue', $insight['title']);
        $this->assertCount(1, $insight['detail']['rows']);
    }

    public function test_avg_completion_delta_is_neutral_when_the_current_window_has_no_data(): void
    {
        $now = CarbonImmutable::parse('2026-06-15 12:00:00');

        $team = $this->makeTeam();
        $manager = $this->makeManager($team);

        // Previous window only: created and completed in May, so no enrolment
        // is active during June and the current window has no average at all.
        $this->travelTo(CarbonImmutable::parse('2026-05-10 09:00:00'));
        $this->makeEnrollment($manager, [
            'completion_pct' => 80,
            'completed_at' => CarbonImmutable::parse('2026-05-12 09:00:00'),
        ]);

        $this->travelTo($now);
        Sanctum::actingAs($manager);

        $kpis = $this->getJson('/api/v1/dashboard/kpis?period=this_month')->assertOk()->json('kpis');
        $avg = collect($kpis)->firstWhere('key', 'avg_completion');

        // No data is not a -100% drop: the delta is the neutral em-dash.
        $this->assertEquals(0, $avg['value']);
        $this->assertEquals(80, $avg['previous']);
        $this->assertSame('—', $avg['delta']['display']);
        $this->assertSame('flat', $avg['delta']['direction']);
        $this->assertSame('neutral', $avg['delta']['sentiment']);
        $this->assertNull($avg['delta']['percent']);
    }

    public function test_avg_completion_caps_dirty_percentages_at_100(): void
    {
        $now = CarbonImmutable::parse('2026-06-15 12:00:00');

        // Create before "now" so the enrolment is active during the window.
        $this->travelTo($now->subDays(5));
        $manager = $this->actingManager();
        $this->makeEnrollment($manager, ['completion_pct' => 150]);

        $this->travelTo($now);

        $kpis = $this->getJson('/api/v1/dashboard/kpis?period=this_month')->assertOk()->json('kpis');
        $avg = collect($kpis)->firstWhere('key', 'avg_completion');

        $this->assertEquals(100, $avg['value']);
    }
}
