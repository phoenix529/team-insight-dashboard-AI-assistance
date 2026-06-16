import { useCallback, useEffect, useMemo, useState } from "react";
import axios from "axios";

import {
  getMe,
  login as loginRequest,
  logout as logoutRequest,
} from "../api/dashboardApi";
import { TOKEN_STORAGE_KEY } from "../api/apiClient";
import { AuthContext } from "./useAuth";
import { logger } from "../lib/logger";
import type { AuthUser } from "../types/dashboard";

export function AuthProvider({ children }: { children: React.ReactNode }) {
  const [user, setUser] = useState<AuthUser | null>(null);

  const [initializing, setInitializing] = useState(
    () => Boolean(window.localStorage.getItem(TOKEN_STORAGE_KEY)),
  );

  // Validate any persisted token on first load.
  useEffect(() => {
    const token = window.localStorage.getItem(TOKEN_STORAGE_KEY);
    if (!token) {
      return;
    }

    const controller = new AbortController();

    getMe(controller.signal)
      .then((authedUser) => {
        setUser(authedUser);
        setInitializing(false);
      })
      .catch((error) => {
        if (axios.isCancel(error)) {
          return;
        }
        if (axios.isAxiosError(error) && error.response?.status === 401) {
          // The token itself is invalid, so drop it.
          window.localStorage.removeItem(TOKEN_STORAGE_KEY);
          setUser(null);
        } else {
          // Network/server hiccup: keep the token so a reload can retry.
          logger.error("Failed to validate the persisted session", error);
        }
        setInitializing(false);
      });

    return () => {
      controller.abort();
    };
  }, []);

  // React to a 401 raised anywhere in the app.
  useEffect(() => {
    const handleUnauthorized = () => setUser(null);
    window.addEventListener("auth:unauthorized", handleUnauthorized);
    return () =>
      window.removeEventListener("auth:unauthorized", handleUnauthorized);
  }, []);

  const login = useCallback(async (email: string, password: string) => {
    const { token, user: authedUser } = await loginRequest(email, password);
    window.localStorage.setItem(TOKEN_STORAGE_KEY, token);
    setUser(authedUser);
  }, []);

  const logout = useCallback(async () => {
    try {
      await logoutRequest();
    } finally {
      window.localStorage.removeItem(TOKEN_STORAGE_KEY);
      setUser(null);
    }
  }, []);

  const value = useMemo(
    () => ({ user, initializing, login, logout }),
    [user, initializing, login, logout],
  );

  return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>;
}
