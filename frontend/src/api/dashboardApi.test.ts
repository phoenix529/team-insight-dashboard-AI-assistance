import { describe, expect, it } from "vitest";

import { toApiParams } from "./dashboardApi";

describe("toApiParams", () => {
  it("maps friendly period keys to the API vocabulary", () => {
    expect(toApiParams({ period: "month" })).toEqual({ period: "this_month" });
    expect(toApiParams({ period: "quarter" })).toEqual({ period: "this_quarter" });
    expect(toApiParams({ period: "ytd" })).toEqual({ period: "ytd" });
    expect(toApiParams({ period: "custom" })).toEqual({ period: "custom" });
  });

  it("includes custom date bounds under start/end", () => {
    expect(
      toApiParams({
        period: "custom",
        startDate: "2026-01-01",
        endDate: "2026-01-31",
      }),
    ).toEqual({ period: "custom", start: "2026-01-01", end: "2026-01-31" });
  });

  it("omits params that are not provided", () => {
    expect(toApiParams({})).toEqual({});
    expect(toApiParams({ period: "month" })).not.toHaveProperty("start");
  });
});
