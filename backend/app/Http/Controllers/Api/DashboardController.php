<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Requests\PeriodRequest;
use App\Models\User;
use App\Services\DashboardWidgetService;
use App\Services\InsightService;
use App\Services\KpiService;
use App\Support\Period;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class DashboardController extends Controller
{
    public function __construct(
        private readonly KpiService $kpiService,
        private readonly InsightService $insightService,
        private readonly DashboardWidgetService $widgetService,
    ) {}

    public function kpis(PeriodRequest $request): JsonResponse
    {
        $period = $request->toPeriod();
        $teamId = $this->teamId($request);

        return response()->json([
            'period' => $this->periodMeta($period),
            'kpis' => $this->kpiService->forTeam($teamId, $period),
        ]);
    }

    public function activity(PeriodRequest $request): JsonResponse
    {
        $period = $request->toPeriod();
        $teamId = $this->teamId($request);

        return response()->json([
            'data' => $this->widgetService->weeklyActivity($teamId, $period),
        ]);
    }

    public function skills(PeriodRequest $request): JsonResponse
    {
        $period = $request->toPeriod();
        $teamId = $this->teamId($request);

        return response()->json([
            'data' => $this->widgetService->skillCoverage($teamId, $period),
        ]);
    }

    public function completion(PeriodRequest $request): JsonResponse
    {
        $period = $request->toPeriod();
        $teamId = $this->teamId($request);

        return response()->json([
            'data' => $this->widgetService->weeklyCompletion($teamId, $period),
        ]);
    }

    public function fleet(Request $request): JsonResponse
    {
        return response()->json([
            'data' => $this->widgetService->fleetMembers($this->teamId($request)),
        ]);
    }

    public function trending(PeriodRequest $request): JsonResponse
    {
        $period = $request->toPeriod();
        $teamId = $this->teamId($request);

        return response()->json([
            'data' => $this->widgetService->trendingCourses($teamId, $period),
        ]);
    }

    public function insights(PeriodRequest $request): JsonResponse
    {
        $period = $request->toPeriod();
        $teamId = $this->teamId($request);

        return response()->json([
            'data' => $this->insightService->forTeam($teamId, $period),
        ]);
    }

    private function teamId(Request $request): int
    {
        /** @var User $user */
        $user = $request->user();

        return (int) $user->team_id;
    }

    /**
     * @return array<string, string>
     */
    private function periodMeta(Period $period): array
    {
        return [
            'key' => $period->key,
            'label' => $period->label,
            'current_start' => $period->currentStart->toIso8601String(),
            'current_end' => $period->currentEnd->toIso8601String(),
            'previous_start' => $period->previousStart->toIso8601String(),
            'previous_end' => $period->previousEnd->toIso8601String(),
        ];
    }
}
