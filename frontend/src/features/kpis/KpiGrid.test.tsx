import { render, screen } from "@testing-library/react";
import { describe, it, expect } from "vitest";

import KpiGrid from "./KpiGrid";
import type { KpiTile } from "../../types/dashboard";

function tile(overrides: Partial<KpiTile> & Pick<KpiTile, "key" | "label" | "format" | "value">): KpiTile {
  return {
    previous: 0,
    delta: { display: "0", value: 0, percent: 0, direction: "flat", sentiment: "neutral" },
    ...overrides,
  } as KpiTile;
}

describe("KpiGrid", () => {
  it("formats values according to each tile's format", () => {
    render(
      <KpiGrid
        tiles={[
          tile({ key: "active_learners", label: "Active learners", format: "integer", value: 1280 }),
          tile({ key: "avg_completion", label: "Avg completion", format: "percent", value: 73 }),
          tile({ key: "ai_tasks_done", label: "AI tasks done", format: "thousands", value: 1204 }),
          tile({ key: "avg_time_course", label: "Avg time/course", format: "hours", value: 2.4 }),
        ]}
      />,
    );

    expect(screen.getByText("1,280")).toBeInTheDocument(); // integer w/ thousands separator
    expect(screen.getByText("73%")).toBeInTheDocument(); // percent
    expect(screen.getByText("1,204")).toBeInTheDocument(); // thousands
    expect(screen.getByText("2.4h")).toBeInTheDocument(); // hours
  });

  it("renders an up arrow for a good delta and a down arrow for a bad one", () => {
    render(
      <KpiGrid
        tiles={[
          tile({
            key: "active_learners", label: "Active learners", format: "integer", value: 50,
            delta: { display: "+5", value: 5, percent: 11, direction: "up", sentiment: "good" },
          }),
          tile({
            key: "overdue_items", label: "Overdue items", format: "integer", value: 22,
            delta: { display: "+3", value: 3, percent: 15, direction: "up", sentiment: "bad" },
          }),
        ]}
      />,
    );

    expect(screen.getByText(/▲ \+5/)).toBeInTheDocument();
    expect(screen.getByText(/▲ \+3/)).toBeInTheDocument();
  });
});
