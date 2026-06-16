import { render, screen } from "@testing-library/react";
import { describe, it, expect, vi, beforeEach } from "vitest";
import type { ReactNode } from "react";

import DashboardPage from "./DashboardPage";
import {
  getActivity,
  getCompletion,
  getFleet,
  getInsights,
  getKpis,
  getPreferences,
  getSkills,
  getTrending,
} from "../api/dashboardApi";
import type { KpiResponse } from "../types/dashboard";

vi.mock("../api/dashboardApi", () => ({
  getKpis: vi.fn(),
  getActivity: vi.fn(),
  getFleet: vi.fn(),
  getInsights: vi.fn(),
  getSkills: vi.fn(),
  getCompletion: vi.fn(),
  getTrending: vi.fn(),
  getPreferences: vi.fn(),
  savePreference: vi.fn(),
}));

vi.mock("../auth/useAuth", () => ({
  useAuth: () => ({
    user: {
      id: 1,
      name: "Mara Chen",
      email: "mara@example.com",
      role: "manager",
      team_id: 7,
      team: "Platform",
    },
    initializing: false,
    login: vi.fn(),
    logout: vi.fn(),
  }),
}));

// Passthrough: the real layout drags in Header/Sidebar and useAuth.
vi.mock("../layout/DashboardLayout", () => ({
  default: ({ children }: { children: ReactNode }) => (
    <div data-testid="dashboard-layout">{children}</div>
  ),
}));

vi.mock("../features/kpis/KpiGrid", () => ({
  default: () => <div data-testid="kpi-grid" />,
}));
vi.mock("../features/charts/LearningActivityWidget", () => ({
  default: () => <div data-testid="learning-activity-widget" />,
}));
vi.mock("../features/charts/SkillCoverageWidget", () => ({
  default: () => <div data-testid="skill-coverage-widget" />,
}));
vi.mock("../features/charts/CompletionRateWidget", () => ({
  default: () => <div data-testid="completion-rate-widget" />,
}));
vi.mock("../features/charts/TrendingContentWidget", () => ({
  default: () => <div data-testid="trending-content-widget" />,
}));
vi.mock("../features/insights/InsightsPanel", () => ({
  default: () => <div data-testid="insights-panel" />,
}));
vi.mock("../features/assistant/AssistantPanel", () => ({
  default: () => <div data-testid="assistant-panel" />,
}));
vi.mock("../features/fleet/FleetPanel", () => ({
  default: () => <div data-testid="fleet-panel" />,
}));
vi.mock("../features/performance/AgentPerformancePanel", () => ({
  default: () => <div data-testid="agent-performance-panel" />,
}));
vi.mock("../features/skills/SkillIntelligencePanel", () => ({
  default: () => <div data-testid="skill-intelligence-panel" />,
  SKILL_STRENGTH_THRESHOLD: 60,
}));
vi.mock("../features/modal/DashboardModal", () => ({
  default: () => null,
}));

vi.mock("../lib/logger", () => ({
  logger: { warn: vi.fn(), error: vi.fn() },
}));

const kpiResponse: KpiResponse = {
  period: {
    key: "this_month",
    label: "This month",
    current_start: "2026-06-01",
    current_end: "2026-06-11",
    previous_start: "2026-05-01",
    previous_end: "2026-05-11",
  },
  kpis: [
    {
      key: "active_learners",
      label: "Active learners",
      format: "integer",
      value: 128,
      previous: 120,
      delta: { display: "+8", value: 8, percent: 7, direction: "up", sentiment: "good" },
    },
  ],
};

const BANNER_TEXT = "Some widgets could not be loaded.";
const FULL_PAGE_ERROR = "Unable to load dashboard data. Please try again.";

describe("DashboardPage", () => {
  beforeEach(() => {
    vi.clearAllMocks();
    vi.mocked(getKpis).mockResolvedValue(kpiResponse);
    vi.mocked(getActivity).mockResolvedValue([]);
    vi.mocked(getFleet).mockResolvedValue([]);
    vi.mocked(getInsights).mockResolvedValue([]);
    vi.mocked(getSkills).mockResolvedValue([]);
    vi.mocked(getCompletion).mockResolvedValue([]);
    vi.mocked(getTrending).mockResolvedValue([]);
    vi.mocked(getPreferences).mockResolvedValue({});
  });

  it("renders the dashboard with no banner when every request succeeds", async () => {
    render(<DashboardPage />);

    expect(await screen.findByTestId("kpi-grid")).toBeInTheDocument();
    expect(screen.getByTestId("dashboard-layout")).toBeInTheDocument();
    expect(screen.queryByText(BANNER_TEXT)).not.toBeInTheDocument();
    expect(screen.queryByText(FULL_PAGE_ERROR)).not.toBeInTheDocument();
  });

  it("shows the degraded banner but keeps the page when a non-KPI request fails", async () => {
    vi.mocked(getTrending).mockRejectedValue(new Error("trending feed down"));

    render(<DashboardPage />);

    const banner = await screen.findByRole("alert");
    expect(banner).toHaveTextContent(BANNER_TEXT);
    expect(screen.getByTestId("kpi-grid")).toBeInTheDocument();
    expect(screen.getByTestId("trending-content-widget")).toBeInTheDocument();
    expect(screen.queryByText(FULL_PAGE_ERROR)).not.toBeInTheDocument();
  });

  it("shows the full-page error and no dashboard content when KPIs fail", async () => {
    vi.mocked(getKpis).mockRejectedValue(new Error("kpis unavailable"));

    render(<DashboardPage />);

    expect(await screen.findByText(FULL_PAGE_ERROR)).toBeInTheDocument();
    expect(screen.queryByTestId("dashboard-layout")).not.toBeInTheDocument();
    expect(screen.queryByTestId("kpi-grid")).not.toBeInTheDocument();
  });
});
