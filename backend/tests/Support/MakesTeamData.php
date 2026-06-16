<?php

namespace Tests\Support;

use App\Models\Agent;
use App\Models\AgentTask;
use App\Models\Course;
use App\Models\Enrollment;
use App\Models\LearningActivity;
use App\Models\Skill;
use App\Models\SkillAssessment;
use App\Models\Team;
use App\Models\User;
use Carbon\CarbonImmutable;

/**
 * Builders for team-scoped test data.
 */
trait MakesTeamData
{
    protected function makeTeam(string $name = 'Engineering'): Team
    {
        return Team::create(['name' => $name]);
    }

    protected function makeManager(Team $team, array $overrides = []): User
    {
        return User::factory()->create(array_merge([
            'team_id' => $team->id,
            'role' => 'manager',
            'status' => 'online',
        ], $overrides));
    }

    protected function makeMember(Team $team, array $overrides = []): User
    {
        return User::factory()->create(array_merge([
            'team_id' => $team->id,
            'role' => 'member',
            'status' => 'idle',
        ], $overrides));
    }

    protected function makeAgent(Team $team, array $overrides = []): Agent
    {
        return Agent::create(array_merge([
            'team_id' => $team->id,
            'name' => 'Agent',
            'role' => 'Bot',
            'status' => 'online',
        ], $overrides));
    }

    protected function makeAgentTask(Agent $agent, string $status, ?CarbonImmutable $completedAt): AgentTask
    {
        return AgentTask::create([
            'agent_id' => $agent->id,
            'title' => 'Task',
            'status' => $status,
            'completed_at' => $completedAt,
        ]);
    }

    protected function makeActivity(User $user, CarbonImmutable $occurredAt, string $type = 'session'): LearningActivity
    {
        return LearningActivity::create([
            'user_id' => $user->id,
            'type' => $type,
            'duration_minutes' => 30,
            'occurred_at' => $occurredAt,
        ]);
    }

    protected function makeAssessment(User $user, int $score, CarbonImmutable $assessedAt, ?Skill $skill = null): SkillAssessment
    {
        $skill ??= Skill::create(['name' => 'Skill '.uniqid()]);

        return SkillAssessment::create([
            'user_id' => $user->id,
            'skill_id' => $skill->id,
            'score' => $score,
            'assessed_at' => $assessedAt,
        ]);
    }

    protected function makeEnrollment(User $user, array $overrides = []): Enrollment
    {
        $course = Course::create(['title' => 'Course '.uniqid(), 'total_lessons' => 10]);

        return Enrollment::create(array_merge([
            'user_id' => $user->id,
            'course_id' => $course->id,
            'completed_lessons' => 0,
            'completion_pct' => 0,
            'hours_spent' => 0,
            'completed_at' => null,
            'due_date' => null,
        ], $overrides));
    }
}
