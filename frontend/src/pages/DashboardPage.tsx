import { useEffect, useMemo, useState } from "react";
import axios from "axios";

import { logger } from "../lib/logger";
import DashboardLayout from "../layout/DashboardLayout";

import KpiGrid from "../features/kpis/KpiGrid";

import {
  getActivity,
  getCompletion,
  getFleet,
  getInsights,
  getKpis,
  getPreferences,
  getSkills,
  getTrending,
  savePreference,
} from "../api/dashboardApi";
import TrendingContentWidget from "../features/charts/TrendingContentWidget";
import CompletionRateWidget from "../features/charts/CompletionRateWidget";
import SkillCoverageWidget from "../features/charts/SkillCoverageWidget";
import LearningActivityWidget from "../features/charts/LearningActivityWidget";
import InsightsPanel from "../features/insights/InsightsPanel";
import AssistantPanel from "../features/assistant/AssistantPanel";
import SkillIntelligencePanel, {
  SKILL_STRENGTH_THRESHOLD,
} from "../features/skills/SkillIntelligencePanel";
import FleetPanel from "../features/fleet/FleetPanel";
import AgentPerformancePanel from "../features/performance/AgentPerformancePanel";
import DashboardModal from "../features/modal/DashboardModal";
import type {
  ActivityWeek,
  CompletionWeek,
  CustomRange,
  FleetMember,
  Insight,
  KpiResponse,
  PeriodKey,
  SkillCoverage,
  TrendingCourse,
} from "../types/dashboard";
import modalStyles from "../features/modal/DashboardModal.module.scss";

// Widget keys persisted in user_preferences + their default chart type.
const WIDGET_DEFAULTS: Record<string, string> = {
  learning_activity: "bar",
  skill_coverage: "pie",
  completion_rate: "line",
  trending_content: "bar",
};

// toISOString() would shift to UTC and land on the wrong day near midnight.
function toLocalDateString(date: Date): string {
  const year = date.getFullYear();
  const month = String(date.getMonth() + 1).padStart(2, "0");
  const day = String(date.getDate()).padStart(2, "0");
  return `${year}-${month}-${day}`;
}

export default function DashboardPage() {
  const now = new Date();
  const today = toLocalDateString(now);
  const monthStart = toLocalDateString(
    new Date(now.getFullYear(), now.getMonth(), 1),
  );

  const [period, setPeriod] = useState<PeriodKey>("month");
  const [kpiResponse, setKpiResponse] = useState<KpiResponse | null>(null);
  const [activeModal, setActiveModal] = useState<string | null>(null);
  const [customRange, setCustomRange] = useState<CustomRange>({
    startDate: monthStart,
    endDate: today,
  });

  const [activity, setActivity] = useState<ActivityWeek[]>([]);
  const [fleet, setFleet] = useState<FleetMember[]>([]);
  const [insights, setInsights] = useState<Insight[]>([]);
  const [skills, setSkills] = useState<SkillCoverage[]>([]);
  const [completion, setCompletion] = useState<CompletionWeek[]>([]);
  const [trending, setTrending] = useState<TrendingCourse[]>([]);
  const [chartModes, setChartModes] = useState<Record<string, string>>(WIDGET_DEFAULTS);
  const [loadError, setLoadError] = useState<string | null>(null);

  useEffect(() => {
    const controller = new AbortController();

    getPreferences(controller.signal)
      .then((saved) => {
        setChartModes({ ...WIDGET_DEFAULTS, ...saved });
      })
      .catch((error) => {
        if (axios.isCancel(error)) {
          return;
        }
        logger.warn("Failed to load saved chart preferences", error);
      });

    return () => {
      controller.abort();
    };
  }, []);

  const handleModeChange = (widget: string, mode: string) => {
    setChartModes((prev) => ({ ...prev, [widget]: mode }));
    void savePreference(widget, mode).catch((error) => {
      // Non-fatal: the toggle still works for this session.
      logger.warn("Failed to persist chart preference", { widget, mode, error });
    });
  };

  useEffect(() => {
    const isCustomRangeComplete =
      period !== "custom" ||
      (customRange.startDate !== "" && customRange.endDate !== "");

    if (!isCustomRangeComplete) {
      return;
    }

    const query =
      period === "custom"
        ? {
            period,
            startDate: customRange.startDate,
            endDate: customRange.endDate,
          }
        : { period };

    // Abort superseded requests on re-run (period change or StrictMode
    // remount) so a slower stale response can't overwrite newer data.
    const controller = new AbortController();
    const { signal } = controller;

    Promise.allSettled([
      getKpis(query, signal),
      getActivity(query, signal),
      getFleet(query, signal),
      getInsights(query, signal),
      getSkills(query, signal),
      getCompletion(query, signal),
      getTrending(query, signal),
    ]).then((results) => {
      // Aborted requests still settle, so bail before the [] fallbacks wipe state.
      if (signal.aborted) {
        return;
      }

      const [
        kpisResult,
        activityResult,
        fleetResult,
        insightsResult,
        skillsResult,
        completionResult,
        trendingResult,
      ] = results;

      // A failed request empties its own widget instead of blanking the page.
      if (kpisResult.status === "fulfilled") {
        setKpiResponse(kpisResult.value);
      }
      setActivity(activityResult.status === "fulfilled" ? activityResult.value : []);
      setFleet(fleetResult.status === "fulfilled" ? fleetResult.value : []);
      setInsights(insightsResult.status === "fulfilled" ? insightsResult.value : []);
      setSkills(skillsResult.status === "fulfilled" ? skillsResult.value : []);
      setCompletion(completionResult.status === "fulfilled" ? completionResult.value : []);
      setTrending(trendingResult.status === "fulfilled" ? trendingResult.value : []);

      const realFailures = results.filter(
        (result): result is PromiseRejectedResult =>
          result.status === "rejected" && !axios.isCancel(result.reason),
      );

      if (realFailures.length > 0) {
        logger.error("Dashboard data requests failed", {
          count: realFailures.length,
          reasons: realFailures.map((failure) => failure.reason),
        });
      }

      if (kpisResult.status === "rejected" && !axios.isCancel(kpisResult.reason)) {
        // KPIs gate the page: without them there is nothing to show.
        setLoadError("Unable to load dashboard data. Please try again.");
      } else if (realFailures.length > 0) {
        setLoadError("Some widgets could not be loaded.");
      } else {
        setLoadError(null);
      }
    });

    return () => {
      controller.abort();
    };
  }, [period, customRange]);

  const kpiMap = useMemo<Record<string, number>>(() => {
    const map: Record<string, number> = {};
    for (const tile of kpiResponse?.kpis ?? []) {
      map[tile.key] = tile.value;
    }
    return map;
  }, [kpiResponse]);

  if (!kpiResponse) {
    return (
      <div role={loadError ? "alert" : undefined} style={{ padding: 24 }}>
        {loadError ?? "Loading…"}
      </div>
    );
  }

  const closeModal = () => setActiveModal(null);
  const openInsight = insights.find((item) => item.id === activeModal);

  const aiAgents = fleet.filter((member) => member.type === "ai");

  let modalContent: {
    title: string;
    columns: string[];
    rows: (string | number)[][];
  } | null = null;

  if (openInsight?.detail) {
    modalContent = {
      title: openInsight.title,
      columns: openInsight.detail.columns,
      rows: openInsight.detail.rows,
    };
  } else if (activeModal === "skills-full") {
    modalContent = {
      title: "Skill intelligence report",
      columns: ["Skill", "Coverage", "Status"],
      rows:
        skills.length > 0
          ? skills.map((item) => [
              item.skill,
              `${item.coverage}%`,
              item.coverage >= SKILL_STRENGTH_THRESHOLD
                ? "Strong"
                : "Needs attention",
            ])
          : [["Skill data unavailable", "—", "—"]],
    };
  } else if (activeModal === "agent-full") {
    modalContent = {
      title: "AI agent fleet",
      columns: ["Name", "Role", "Status", "Tasks"],
      rows: aiAgents.map((member) => [
        member.name,
        member.role,
        member.status,
        `${member.tasks ?? 0} tasks`,
      ]),
    };
  }

  return (
    <DashboardLayout
      period={period}
      onPeriodChange={setPeriod}
      customRange={customRange}
      onCustomRangeChange={setCustomRange}
    >
      {loadError ? (
        <div
          role="alert"
          style={{
            padding: "10px 14px",
            marginBottom: 12,
            borderRadius: 8,
            background: "rgba(248, 113, 113, 0.12)",
            border: "1px solid rgba(248, 113, 113, 0.3)",
            color: "#f87171",
            fontSize: 13,
          }}
        >
          {loadError}
        </div>
      ) : null}

      <KpiGrid tiles={kpiResponse.kpis} />

      <InsightsPanel data={insights} onOpenDetail={setActiveModal} />

      <AssistantPanel
        kpis={kpiMap}
        activity={activity}
        fleet={fleet}
        insights={insights}
        skills={skills}
      />

      <section className="grid grid-cols-1 gap-3 mb-[18px] sm:grid-cols-2 xl:grid-cols-4">
        <LearningActivityWidget
          data={activity}
          mode={chartModes.learning_activity}
          onModeChange={(mode) => handleModeChange("learning_activity", mode)}
        />
        <SkillCoverageWidget
          data={skills}
          mode={chartModes.skill_coverage}
          onModeChange={(mode) => handleModeChange("skill_coverage", mode)}
        />
        <CompletionRateWidget
          data={completion}
          mode={chartModes.completion_rate}
          onModeChange={(mode) => handleModeChange("completion_rate", mode)}
        />
        <TrendingContentWidget
          data={trending}
          mode={chartModes.trending_content}
          onModeChange={(mode) => handleModeChange("trending_content", mode)}
        />
      </section>

      <FleetPanel data={fleet} />

      <section className="grid grid-cols-1 gap-3 mb-5 md:grid-cols-2">
        <SkillIntelligencePanel
          data={skills}
          onOpenFullReport={() => setActiveModal("skills-full")}
        />
        <AgentPerformancePanel
          agents={aiAgents}
          onViewAll={() => setActiveModal("agent-full")}
        />
      </section>

      <DashboardModal
        open={activeModal !== null}
        title={modalContent?.title ?? ""}
        onClose={closeModal}
      >
        {modalContent ? (
          <table className={modalStyles.table}>
            <thead>
              <tr>
                {modalContent.columns.map((column) => (
                  <th key={column} scope="col">{column}</th>
                ))}
              </tr>
            </thead>
            <tbody>
              {modalContent.rows.map((row, rowIndex) => (
                <tr key={rowIndex}>
                  {row.map((cell, cellIndex) => (
                    <td key={cellIndex}>{cell}</td>
                  ))}
                </tr>
              ))}
            </tbody>
          </table>
        ) : null}
      </DashboardModal>
    </DashboardLayout>
  );
}
