import { render, screen } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { describe, it, expect, vi } from "vitest";

import LearningActivityWidget from "./LearningActivityWidget";

const sample = [
  { week: "2026-05-04", sessions: 12, completions: 5, assessments: 3 },
  { week: "2026-05-11", sessions: 9, completions: 7, assessments: 2 },
];

describe("LearningActivityWidget", () => {
  it("renders a data table in table mode", () => {
    render(<LearningActivityWidget data={sample} mode="table" onModeChange={() => {}} />);

    // Week labels are the raw date sliced to MM-DD.
    expect(screen.getByRole("columnheader", { name: "Sessions" })).toBeInTheDocument();
    expect(screen.getByText("05-04")).toBeInTheDocument();
    expect(screen.getByText("12")).toBeInTheDocument();
  });

  it("does not render the table when in a chart mode", () => {
    render(<LearningActivityWidget data={sample} mode="bar" onModeChange={() => {}} />);
    expect(screen.queryByRole("table")).not.toBeInTheDocument();
  });

  it("shows an empty state when there is no data", () => {
    render(<LearningActivityWidget data={[]} mode="bar" onModeChange={() => {}} />);
    expect(screen.getByText(/no learning activity/i)).toBeInTheDocument();
  });

  it("calls onModeChange when a mode button is clicked", async () => {
    const onModeChange = vi.fn();
    render(<LearningActivityWidget data={sample} mode="bar" onModeChange={onModeChange} />);

    await userEvent.click(screen.getByRole("button", { name: "Table" }));
    expect(onModeChange).toHaveBeenCalledWith("table");
  });
});
