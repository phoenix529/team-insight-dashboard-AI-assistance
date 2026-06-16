<?php

namespace Tests\Feature;

use App\Models\Skill;
use Carbon\CarbonImmutable;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Laravel\Sanctum\Sanctum;
use Tests\Support\MakesTeamData;
use Tests\TestCase;

class InsightRulesTest extends TestCase
{
    use MakesTeamData;
    use RefreshDatabase;

    public function test_weak_skill_averages_produce_a_skill_gap_insight(): void
    {
        $now = CarbonImmutable::parse('2026-06-15 12:00:00');
        $this->travelTo($now);

        $team = $this->makeTeam();
        $manager = $this->makeManager($team);
        $member = $this->makeMember($team);

        // Average 40: below weak_below (60) and below high_below (50) => high.
        $skill = Skill::create(['name' => 'Kubernetes']);
        $this->makeAssessment($manager, 30, $now->subDays(3), $skill);
        $this->makeAssessment($member, 50, $now->subDays(2), $skill);

        Sanctum::actingAs($manager);

        $insights = $this->getJson('/api/v1/dashboard/insights?period=this_month')->assertOk()->json('data');
        $gap = collect($insights)->firstWhere('id', 'skill-gaps');

        $this->assertNotNull($gap);
        $this->assertSame('high', $gap['severity']);
        $this->assertSame([['Kubernetes', '40%']], $gap['detail']['rows']);
    }

    public function test_a_skill_average_at_the_threshold_emits_no_skill_gap_insight(): void
    {
        $now = CarbonImmutable::parse('2026-06-15 12:00:00');
        $this->travelTo($now);

        $team = $this->makeTeam();
        $manager = $this->makeManager($team);

        // Exactly weak_below (60): the rule only fires strictly below it.
        $this->makeAssessment($manager, 60, $now->subDays(3));

        Sanctum::actingAs($manager);

        $insights = $this->getJson('/api/v1/dashboard/insights?period=this_month')->assertOk()->json('data');

        $this->assertNull(collect($insights)->firstWhere('id', 'skill-gaps'));
    }

    public function test_a_mostly_inactive_team_produces_a_high_severity_insight(): void
    {
        $now = CarbonImmutable::parse('2026-06-15 12:00:00');
        $this->travelTo($now);

        $team = $this->makeTeam();
        $manager = $this->makeManager($team);
        $members = [];
        for ($i = 0; $i < 4; $i++) {
            $members[] = $this->makeMember($team);
        }

        // 2 of 5 users active => 3 inactive, ratio 0.6 >= high (0.4).
        $this->makeActivity($manager, $now->subDays(2));
        $this->makeActivity($members[0], $now->subDays(1));

        Sanctum::actingAs($manager);

        $insights = $this->getJson('/api/v1/dashboard/insights?period=this_month')->assertOk()->json('data');
        $inactive = collect($insights)->firstWhere('id', 'inactive-learners');

        $this->assertNotNull($inactive);
        $this->assertSame('high', $inactive['severity']);
        $this->assertSame('3 member(s) inactive this period', $inactive['title']);
        $this->assertCount(3, $inactive['detail']['rows']);
    }

    public function test_a_cross_period_completion_drop_produces_a_completion_trend_insight(): void
    {
        $now = CarbonImmutable::parse('2026-06-15 12:00:00');

        $team = $this->makeTeam();
        $manager = $this->makeManager($team);

        // Previous window only: created and completed in May (completed_at
        // before currentStart drops it from the current window's average).
        $this->travelTo(CarbonImmutable::parse('2026-05-10 09:00:00'));
        $this->makeEnrollment($manager, [
            'completion_pct' => 100,
            'completed_at' => CarbonImmutable::parse('2026-05-12 09:00:00'),
        ]);

        // Current window only: created in June, still open.
        $this->travelTo(CarbonImmutable::parse('2026-06-05 09:00:00'));
        $this->makeEnrollment($manager, ['completion_pct' => 20, 'completed_at' => null]);

        $this->travelTo($now);
        Sanctum::actingAs($manager);

        $insights = $this->getJson('/api/v1/dashboard/insights?period=this_month')->assertOk()->json('data');
        $trend = collect($insights)->firstWhere('id', 'completion-trend');

        // Drop of 80 points >= high threshold (10).
        $this->assertNotNull($trend);
        $this->assertSame('high', $trend['severity']);
        $this->assertStringContainsString('fell from 100% to 20%', $trend['message']);
    }

    public function test_no_completion_trend_insight_when_the_current_window_has_no_data(): void
    {
        $now = CarbonImmutable::parse('2026-06-15 12:00:00');

        $team = $this->makeTeam();
        $manager = $this->makeManager($team);

        // Previous window only: created and completed in May, so June has no
        // active enrolments and therefore no current average to compare.
        $this->travelTo(CarbonImmutable::parse('2026-05-10 09:00:00'));
        $this->makeEnrollment($manager, [
            'completion_pct' => 100,
            'completed_at' => CarbonImmutable::parse('2026-05-12 09:00:00'),
        ]);

        $this->travelTo($now);
        Sanctum::actingAs($manager);

        $insights = $this->getJson('/api/v1/dashboard/insights?period=this_month')->assertOk()->json('data');

        // No data in the current window is not a drop to 0%: no insight.
        $this->assertNull(collect($insights)->firstWhere('id', 'completion-trend'));
    }
}
