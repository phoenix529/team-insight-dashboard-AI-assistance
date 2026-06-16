import { fireEvent, render, screen, waitFor } from "@testing-library/react";
import { describe, it, expect, vi, beforeEach } from "vitest";
import { AxiosError } from "axios";
import type { AxiosResponse } from "axios";

import { AuthProvider } from "./AuthContext";
import { useAuth } from "./useAuth";
import { getMe } from "../api/dashboardApi";
import { TOKEN_STORAGE_KEY } from "../api/apiClient";
import { logger } from "../lib/logger";
import type { AuthUser } from "../types/dashboard";

// Mock only the network calls so the tests use the provider's real storage key.
vi.mock("../api/dashboardApi", async (importOriginal) => {
  const actual = await importOriginal<typeof import("../api/dashboardApi")>();
  return {
    ...actual,
    getMe: vi.fn(),
    login: vi.fn(),
    logout: vi.fn(),
  };
});

vi.mock("../lib/logger", () => ({
  logger: { warn: vi.fn(), error: vi.fn() },
}));

const manager: AuthUser = {
  id: 1,
  name: "Mara Chen",
  email: "mara@example.com",
  role: "manager",
  team_id: 7,
  team: "Platform",
};

function AuthProbe() {
  const { user, initializing } = useAuth();
  return (
    <div>
      <span data-testid="initializing">{initializing ? "yes" : "no"}</span>
      <span data-testid="user">{user ? user.name : "no-user"}</span>
    </div>
  );
}

function renderProvider() {
  return render(
    <AuthProvider>
      <AuthProbe />
    </AuthProvider>,
  );
}

async function waitForInitToFinish() {
  await waitFor(() =>
    expect(screen.getByTestId("initializing")).toHaveTextContent("no"),
  );
}

describe("AuthProvider", () => {
  beforeEach(() => {
    vi.clearAllMocks();
    window.localStorage.clear();
  });

  it("validates a persisted token on load and exposes the user", async () => {
    window.localStorage.setItem(TOKEN_STORAGE_KEY, "persisted-token");
    vi.mocked(getMe).mockResolvedValue(manager);

    renderProvider();

    // A stored token means the provider starts in the initializing state.
    expect(screen.getByTestId("initializing")).toHaveTextContent("yes");

    await waitFor(() =>
      expect(screen.getByTestId("user")).toHaveTextContent("Mara Chen"),
    );
    expect(screen.getByTestId("initializing")).toHaveTextContent("no");
    expect(window.localStorage.getItem(TOKEN_STORAGE_KEY)).toBe("persisted-token");
  });

  it("removes the token when the API rejects it with a 401", async () => {
    window.localStorage.setItem(TOKEN_STORAGE_KEY, "stale-token");
    vi.mocked(getMe).mockRejectedValue(
      new AxiosError(
        "Unauthenticated",
        "ERR_BAD_REQUEST",
        undefined,
        undefined,
        { status: 401 } as AxiosResponse,
      ),
    );

    renderProvider();
    await waitForInitToFinish();

    expect(window.localStorage.getItem(TOKEN_STORAGE_KEY)).toBeNull();
    expect(screen.getByTestId("user")).toHaveTextContent("no-user");
  });

  it("keeps the token when validation fails with a non-401 error", async () => {
    window.localStorage.setItem(TOKEN_STORAGE_KEY, "still-valid-token");
    vi.mocked(getMe).mockRejectedValue(new Error("network down"));

    renderProvider();
    await waitForInitToFinish();

    expect(window.localStorage.getItem(TOKEN_STORAGE_KEY)).toBe("still-valid-token");
    expect(screen.getByTestId("user")).toHaveTextContent("no-user");
    expect(logger.error).toHaveBeenCalledWith(
      "Failed to validate the persisted session",
      expect.any(Error),
    );
  });

  it("clears the user when an auth:unauthorized event is dispatched", async () => {
    window.localStorage.setItem(TOKEN_STORAGE_KEY, "persisted-token");
    vi.mocked(getMe).mockResolvedValue(manager);

    renderProvider();
    await waitFor(() =>
      expect(screen.getByTestId("user")).toHaveTextContent("Mara Chen"),
    );

    fireEvent(window, new Event("auth:unauthorized"));

    expect(screen.getByTestId("user")).toHaveTextContent("no-user");
  });
});
