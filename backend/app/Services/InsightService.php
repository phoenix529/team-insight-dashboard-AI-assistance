<?php

namespace App\Services;

use App\Models\Enrollment;
use App\Models\LearningActivity;
use App\Models\SkillAssessment;
use App\Models\User;
use App\Support\CompletionMetric;
use App\Support\Period;
use Carbon\CarbonImmutable;
use Illuminate\Support\Facades\DB;

/**
 * Rule-based insights. Each rule checks the team's data for the period
 * against config thresholds and, when crossed, emits a severity, a primary
 * action, and a "dig deeper" detail table for the modal.
 */
class InsightService
{
    /**
     * @return array<int, array<string, mixed>>
     */
    public function forTeam(int $teamId, Period $period): array
    {
        $userIds = User::idsForTeam($teamId);

        if ($userIds === []) {
            return [];
        }

        return array_values(array_filter([
            $this->overdueInsight($userIds, $period),
            $this->skillGapInsight($userIds, $period),
            $this->inactiveLearnersInsight($userIds, $period),
            $this->completionTrendInsight($userIds, $period),
        ]));
    }

    /**
     * @param  list<int>  $userIds
     * @return array<string, mixed>|null
     */
    private function overdueInsight(array $userIds, Period $period): ?array
    {
        $query = Enrollment::query()
            ->whereIn('user_id', $userIds)
            ->whereNull('completed_at')
            ->whereNotNull('due_date')
            // due_date is a DATE: due today is not overdue until the day ends.
            ->where('due_date', '<', $period->currentEnd->startOfDay());

        $count = (clone $query)->count();

        if ($count === 0) {
            return null;
        }

        // Hydrate only the detail-table rows. The count above covers the title.
        $overdue = $query
            ->with(['user:id,name', 'course:id,title'])
            ->orderBy('due_date')
            ->limit((int) config('insights.detail_rows', 20))
            ->get();

        $severity = $this->severityFor(
            (float) $count,
            (float) config('insights.overdue.high'),
            (float) config('insights.overdue.medium'),
        );

        return [
            'id' => 'overdue-items',
            'category' => 'Compliance gap',
            'severity' => $severity,
            'title' => "{$count} learning items are overdue",
            'message' => "{$count} assigned items are past their due date and still incomplete.",
            'action' => 'Review overdue assignments',
            'detail' => [
                'columns' => ['Member', 'Course', 'Due date'],
                'rows' => $overdue->map(fn (Enrollment $enrollment): array => [
                    $enrollment->user?->name ?? '—',
                    $enrollment->course?->title ?? '—',
                    $enrollment->due_date?->toDateString() ?? '—',
                ])->all(),
            ],
        ];
    }

    /**
     * @param  list<int>  $userIds
     * @return array<string, mixed>|null
     */
    private function skillGapInsight(array $userIds, Period $period): ?array
    {
        $weak = SkillAssessment::query()
            ->join('skills', 'skills.id', '=', 'skill_assessments.skill_id')
            ->whereIn('skill_assessments.user_id', $userIds)
            ->withinWindow('skill_assessments.assessed_at', $period->currentStart, $period->currentEnd)
            ->groupBy('skills.id', 'skills.name')
            ->havingRaw('AVG(skill_assessments.score) < ?', [(int) config('insights.skill_gap.weak_below')])
            ->select('skills.name', DB::raw('ROUND(AVG(skill_assessments.score)) as avg_score'))
            ->orderBy('avg_score')
            ->get();

        if ($weak->isEmpty()) {
            return null;
        }

        $lowest = (float) $weak->first()->avg_score;
        $severity = $lowest < (int) config('insights.skill_gap.high_below') ? 'high' : 'medium';
        $names = $weak->pluck('name')->take(3)->implode(', ');

        return [
            'id' => 'skill-gaps',
            'category' => 'Skill gap',
            'severity' => $severity,
            'title' => $weak->count().' skill area(s) below target',
            'message' => "Team scoring is weakest in: {$names}.",
            'action' => 'Assign targeted training',
            'detail' => [
                'columns' => ['Skill', 'Average score'],
                'rows' => $weak->map(fn ($row): array => [
                    (string) $row->name,
                    (int) $row->avg_score.'%',
                ])->all(),
            ],
        ];
    }

    /**
     * @param  list<int>  $userIds
     * @return array<string, mixed>|null
     */
    private function inactiveLearnersInsight(array $userIds, Period $period): ?array
    {
        /** @var list<int> $activeIds */
        $activeIds = LearningActivity::query()
            ->whereIn('user_id', $userIds)
            ->withinWindow('occurred_at', $period->currentStart, $period->currentEnd)
            ->distinct()
            ->pluck('user_id')
            ->all();

        $inactive = User::query()
            ->whereIn('id', $userIds)
            ->whereNotIn('id', $activeIds)
            ->orderBy('name')
            ->get(['id', 'name']);

        $count = $inactive->count();

        if ($count === 0) {
            return null;
        }

        $ratio = $count / count($userIds);
        $severity = $this->severityFor(
            $ratio,
            (float) config('insights.inactive_ratio.high'),
            (float) config('insights.inactive_ratio.medium'),
        );

        return [
            'id' => 'inactive-learners',
            'category' => 'Engagement',
            'severity' => $severity,
            'title' => "{$count} member(s) inactive this period",
            'message' => "{$count} team members logged no learning activity in the selected period.",
            'action' => 'Nudge inactive members',
            'detail' => [
                'columns' => ['Member'],
                'rows' => $inactive->take((int) config('insights.detail_rows', 20))->map(fn (User $user): array => [$user->name])->all(),
            ],
        ];
    }

    /**
     * @param  list<int>  $userIds
     * @return array<string, mixed>|null
     */
    private function completionTrendInsight(array $userIds, Period $period): ?array
    {
        $current = $this->avgCompletion($userIds, $period->currentStart, $period->currentEnd);
        $previous = $this->avgCompletion($userIds, $period->previousStart, $period->previousEnd);

        // No average means no data, not a drop. Stay silent rather than report 0%.
        if ($current === null || $previous === null) {
            return null;
        }

        $drop = $previous - $current;

        if ($drop < (float) config('insights.completion_trend.min_drop')) {
            return null;
        }

        $severity = $this->severityFor(
            $drop,
            (float) config('insights.completion_trend.high'),
            (float) config('insights.completion_trend.medium'),
        );

        return [
            'id' => 'completion-trend',
            'category' => 'Content trend',
            'severity' => $severity,
            'title' => 'Average completion is trending down',
            'message' => 'Average completion fell from '.(int) round($previous).'% to '.(int) round($current).'% versus the previous period.',
            'action' => 'Investigate stalled courses',
            'detail' => [
                'columns' => ['Metric', 'Value'],
                'rows' => [
                    ['Previous period completion', (int) round($previous).'%'],
                    ['Current period completion', (int) round($current).'%'],
                    ['Change', '−'.(int) round($drop).' pts'],
                ],
            ],
        ];
    }

    /**
     * @param  list<int>  $userIds
     */
    private function avgCompletion(array $userIds, CarbonImmutable $start, CarbonImmutable $end): ?float
    {
        return CompletionMetric::averageFor($userIds, $start, $end);
    }

    private function severityFor(float $value, float $high, float $medium): string
    {
        if ($value >= $high) {
            return 'high';
        }

        if ($value >= $medium) {
            return 'medium';
        }

        return 'low';
    }
}
