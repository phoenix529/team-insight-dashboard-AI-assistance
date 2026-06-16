<?php

namespace App\Support;

use App\Models\Enrollment;
use Carbon\CarbonInterface;
use Illuminate\Support\Facades\DB;

/**
 * Shared "average completion %" metric for the KPI tile and the insight
 * rule. Completion is capped at 100% to absorb dirty data and measured over
 * enrolments active within the window. No data yields null, not 0%.
 */
final class CompletionMetric
{
    /**
     * Mean completion percentage (0–100) over [start, end). Null when there
     * are no users or no matching enrolments.
     *
     * @param  list<int>  $userIds
     */
    public static function averageFor(array $userIds, CarbonInterface $start, CarbonInterface $end): ?float
    {
        if ($userIds === []) {
            return null;
        }

        $average = Enrollment::query()
            ->whereIn('user_id', $userIds)
            ->activeDuring($start, $end)
            ->avg(DB::raw('LEAST(completion_pct, 100)'));

        return $average === null ? null : (float) $average;
    }
}
