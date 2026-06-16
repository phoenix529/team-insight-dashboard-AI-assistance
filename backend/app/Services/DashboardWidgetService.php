<?php

namespace App\Services;

use App\Models\Agent;
use App\Models\AgentTask;
use App\Models\Course;
use App\Models\Enrollment;
use App\Models\LearningActivity;
use App\Models\SkillAssessment;
use App\Models\User;
use App\Support\Period;
use Illuminate\Contracts\Database\Query\Expression;
use Illuminate\Support\Facades\DB;

/**
 * One method per dashboard widget endpoint, each returning the
 * ready-to-serialise payload scoped to the manager's team.
 */
class DashboardWidgetService
{
    /**
     * Learning activity per ISO week: sessions / completions / assessments.
     *
     * @return array<int, array<string, mixed>>
     */
    public function weeklyActivity(int $teamId, Period $period): array
    {
        $userIds = User::idsForTeam($teamId);

        $rows = LearningActivity::query()
            ->whereIn('user_id', $userIds)
            ->withinWindow('occurred_at', $period->currentStart, $period->currentEnd)
            ->select(
                $this->weekBucket('occurred_at'),
                'type',
                DB::raw('COUNT(*) as total'),
            )
            ->groupBy('week', 'type')
            ->orderBy('week')
            ->get();

        $weeks = [];
        foreach ($rows as $row) {
            $week = (string) $row->week;
            $weeks[$week] ??= ['week' => $week, 'sessions' => 0, 'completions' => 0, 'assessments' => 0];

            match ($row->type) {
                'session', 'course_started' => $weeks[$week]['sessions'] += (int) $row->total,
                'lesson_completed' => $weeks[$week]['completions'] += (int) $row->total,
                'assessment_submitted' => $weeks[$week]['assessments'] += (int) $row->total,
                default => null,
            };
        }

        return array_values($weeks);
    }

    /**
     * Coverage = the team's average assessment score per skill.
     *
     * @return array<int, array<string, mixed>>
     */
    public function skillCoverage(int $teamId, Period $period): array
    {
        $userIds = User::idsForTeam($teamId);

        return SkillAssessment::query()
            ->join('skills', 'skills.id', '=', 'skill_assessments.skill_id')
            ->whereIn('skill_assessments.user_id', $userIds)
            ->withinWindow('skill_assessments.assessed_at', $period->currentStart, $period->currentEnd)
            ->groupBy('skills.id', 'skills.name')
            ->select('skills.name', DB::raw('ROUND(AVG(skill_assessments.score)) as coverage'))
            ->orderByDesc('coverage')
            ->get()
            ->map(fn ($row): array => [
                'skill' => (string) $row->name,
                'coverage' => (int) $row->coverage,
            ])
            ->all();
    }

    /**
     * Completion rate: human course completions vs AI tasks completed per week.
     *
     * @return array<int, array<string, mixed>>
     */
    public function weeklyCompletion(int $teamId, Period $period): array
    {
        $userIds = User::idsForTeam($teamId);
        $agentIds = Agent::idsForTeam($teamId);

        $human = Enrollment::query()
            ->whereIn('user_id', $userIds)
            ->whereNotNull('completed_at')
            ->withinWindow('completed_at', $period->currentStart, $period->currentEnd)
            ->select($this->weekBucket('completed_at'), DB::raw('COUNT(*) as total'))
            ->groupBy('week')
            ->pluck('total', 'week');

        $ai = AgentTask::query()
            ->whereIn('agent_id', $agentIds)
            ->where('status', 'completed')
            ->withinWindow('completed_at', $period->currentStart, $period->currentEnd)
            ->select($this->weekBucket('completed_at'), DB::raw('COUNT(*) as total'))
            ->groupBy('week')
            ->pluck('total', 'week');

        $weeks = collect($human->keys())->merge($ai->keys())->unique()->sort()->values();

        return $weeks->map(fn (string $week): array => [
            'week' => $week,
            'human' => (int) ($human[$week] ?? 0),
            'ai' => (int) ($ai[$week] ?? 0),
        ])->all();
    }

    /**
     * Humans and AI agents in one list.
     *
     * @return array<int, array<string, mixed>>
     */
    public function fleetMembers(int $teamId): array
    {
        $humans = User::query()
            ->where('team_id', $teamId)
            ->orderBy('name')
            ->get(['id', 'name', 'title', 'status', 'role'])
            ->map(fn (User $user): array => [
                'id' => 'user-'.$user->id,
                'type' => 'human',
                'name' => $user->name,
                'role' => $user->title ?? ($user->isManager() ? 'Manager' : 'Team member'),
                'status' => $user->status,
                'tasks_completed' => null,
            ]);

        $agents = Agent::query()
            ->where('team_id', $teamId)
            ->withCount(['tasks as tasks_completed' => fn ($query) => $query->where('status', 'completed')])
            ->orderBy('name')
            ->get()
            ->map(fn (Agent $agent): array => [
                'id' => 'agent-'.$agent->id,
                'type' => 'ai',
                'name' => $agent->name,
                'role' => $agent->role ?? 'AI agent',
                'status' => $agent->status,
                'tasks_completed' => (int) $agent->tasks_completed,
            ]);

        return $humans->concat($agents)->values()->all();
    }

    /**
     * Top courses by enrolment volume within the team.
     *
     * @return array<int, array<string, mixed>>
     */
    public function trendingCourses(int $teamId, Period $period): array
    {
        $userIds = User::idsForTeam($teamId);

        // Aliased so the count attribute cannot shadow the enrollments()
        // relation. The API key stays "enrollments".
        return Course::query()
            ->withCount(['enrollments as enrollment_count' => fn ($query) => $query
                ->whereIn('user_id', $userIds)
                // Enrolment volume, not completions: created_at is the right column here.
                ->withinWindow('created_at', $period->currentStart, $period->currentEnd)])
            ->orderByDesc('enrollment_count')
            ->limit((int) config('insights.trending_limit', 8))
            ->get()
            ->map(fn (Course $course): array => [
                'title' => $course->title,
                'enrollments' => (int) $course->enrollment_count,
            ])
            ->filter(fn (array $row): bool => $row['enrollments'] > 0)
            ->values()
            ->all();
    }

    /**
     * Postgres-only: buckets a timestamp into its ISO week, emitted as the
     * week's start date and aliased "week".
     */
    private function weekBucket(string $column): Expression
    {
        return DB::raw("to_char(date_trunc('week', {$column}), 'YYYY-MM-DD') as week");
    }
}
