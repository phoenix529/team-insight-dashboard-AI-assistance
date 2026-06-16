<?php

namespace App\Services;

use App\Models\Agent;
use App\Models\AgentTask;
use App\Models\Enrollment;
use App\Models\LearningActivity;
use App\Models\SkillAssessment;
use App\Models\User;
use App\Support\CompletionMetric;
use App\Support\KpiTileBuilder;
use App\Support\Period;
use Carbon\CarbonImmutable;
use Illuminate\Support\Collection;

class KpiService
{
    /**
     * @return array<int, array<string, mixed>>
     */
    public function forTeam(int $teamId, Period $period): array
    {
        $userIds = User::idsForTeam($teamId);
        $agentIds = Agent::idsForTeam($teamId);

        return [
            KpiTileBuilder::build(
                key: 'active_learners',
                label: 'Active learners',
                format: 'integer',
                higherIsGood: true,
                deltaUnit: 'count',
                current: $this->activeLearners($userIds, $period->currentStart, $period->currentEnd),
                previous: $this->activeLearners($userIds, $period->previousStart, $period->previousEnd),
            ),
            KpiTileBuilder::build(
                key: 'avg_completion',
                label: 'Avg completion',
                format: 'percent',
                higherIsGood: true,
                deltaUnit: 'pct',
                current: $this->avgCompletion($userIds, $period->currentStart, $period->currentEnd),
                previous: $this->avgCompletion($userIds, $period->previousStart, $period->previousEnd),
            ),
            KpiTileBuilder::build(
                key: 'skills_assessed',
                label: 'Skills assessed',
                format: 'integer',
                higherIsGood: true,
                deltaUnit: 'count',
                current: $this->skillsAssessed($userIds, $period->currentStart, $period->currentEnd),
                previous: $this->skillsAssessed($userIds, $period->previousStart, $period->previousEnd),
            ),
            KpiTileBuilder::build(
                key: 'ai_tasks_done',
                label: 'AI tasks done',
                format: 'thousands',
                higherIsGood: true,
                deltaUnit: 'count',
                current: $this->aiTasksDone($agentIds, $period->currentStart, $period->currentEnd),
                previous: $this->aiTasksDone($agentIds, $period->previousStart, $period->previousEnd),
            ),
            KpiTileBuilder::build(
                key: 'avg_time_course',
                label: 'Avg time/course',
                format: 'hours',
                higherIsGood: false,
                deltaUnit: 'h',
                current: $this->avgTimePerCourse($userIds, $period->currentStart, $period->currentEnd),
                previous: $this->avgTimePerCourse($userIds, $period->previousStart, $period->previousEnd),
            ),
            KpiTileBuilder::build(
                key: 'overdue_items',
                label: 'Overdue items',
                format: 'integer',
                higherIsGood: false,
                deltaUnit: 'count',
                // Point-in-time snapshot at the end of each window.
                current: $this->overdueItems($userIds, $period->currentEnd),
                previous: $this->overdueItems($userIds, $period->previousEnd),
            ),
        ];
    }

    /**
     * @param  list<int>  $userIds
     */
    private function activeLearners(array $userIds, CarbonImmutable $start, CarbonImmutable $end): int
    {
        if ($userIds === []) {
            return 0;
        }

        return LearningActivity::query()
            ->whereIn('user_id', $userIds)
            ->withinWindow('occurred_at', $start, $end)
            ->distinct('user_id')
            ->count('user_id');
    }

    /**
     * Null when the window has no data, so the tile shows a neutral delta
     * instead of 0%.
     *
     * @param  list<int>  $userIds
     */
    private function avgCompletion(array $userIds, CarbonImmutable $start, CarbonImmutable $end): ?float
    {
        $average = CompletionMetric::averageFor($userIds, $start, $end);

        return $average === null ? null : round($average);
    }

    /**
     * @param  list<int>  $userIds
     */
    private function skillsAssessed(array $userIds, CarbonImmutable $start, CarbonImmutable $end): int
    {
        if ($userIds === []) {
            return 0;
        }

        return SkillAssessment::query()
            ->whereIn('user_id', $userIds)
            ->withinWindow('assessed_at', $start, $end)
            ->count();
    }

    /**
     * @param  list<int>  $agentIds
     */
    private function aiTasksDone(array $agentIds, CarbonImmutable $start, CarbonImmutable $end): int
    {
        if ($agentIds === []) {
            return 0;
        }

        return AgentTask::query()
            ->whereIn('agent_id', $agentIds)
            ->where('status', 'completed')
            ->withinWindow('completed_at', $start, $end)
            ->count();
    }

    /**
     * Mean hours per completed course, trimmed at
     * insights.avg_time.trim_percentile to drop idle-session outliers.
     *
     * @param  list<int>  $userIds
     */
    private function avgTimePerCourse(array $userIds, CarbonImmutable $start, CarbonImmutable $end): float
    {
        if ($userIds === []) {
            return 0.0;
        }

        /** @var Collection<int, float> $hours */
        $hours = Enrollment::query()
            ->whereIn('user_id', $userIds)
            ->whereNotNull('completed_at')
            ->withinWindow('completed_at', $start, $end)
            ->orderBy('hours_spent')
            ->pluck('hours_spent')
            ->map(fn ($value): float => (float) $value);

        if ($hours->isEmpty()) {
            return 0.0;
        }

        // Sorted ascending, so keeping the first ceil(count * percentile)
        // entries drops the longest durations. Small samples pass untrimmed.
        $keepCount = max((int) ceil($hours->count() * (float) config('insights.avg_time.trim_percentile')), 1);
        $trimmed = $hours->take($keepCount);

        return round((float) $trimmed->avg(), 1);
    }

    /**
     * @param  list<int>  $userIds
     */
    private function overdueItems(array $userIds, CarbonImmutable $asOf): int
    {
        if ($userIds === []) {
            return 0;
        }

        return Enrollment::query()
            ->whereIn('user_id', $userIds)
            ->whereNull('completed_at')
            ->whereNotNull('due_date')
            // due_date is a DATE: due today is not overdue until the day ends.
            ->where('due_date', '<', $asOf->startOfDay())
            ->count();
    }
}
