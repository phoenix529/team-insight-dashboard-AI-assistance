import { Component, type ErrorInfo, type ReactNode } from "react";

import { logger } from "../lib/logger";

type Props = {
  children: ReactNode;
};

type State = {
  hasError: boolean;
};

/** Catches render errors below it. Recovery is a full page reload. */
export default class ErrorBoundary extends Component<Props, State> {
  state: State = { hasError: false };

  static getDerivedStateFromError(): State {
    return { hasError: true };
  }

  componentDidCatch(error: Error, info: ErrorInfo): void {
    logger.error("Unhandled render error", { error, info });
  }

  render(): ReactNode {
    if (!this.state.hasError) {
      return this.props.children;
    }

    return (
      <div
        role="alert"
        style={{
          minHeight: "100vh",
          display: "flex",
          flexDirection: "column",
          alignItems: "center",
          justifyContent: "center",
          gap: 12,
          padding: 24,
          background: "var(--bg)",
          color: "var(--text)",
        }}
      >
        <p style={{ fontSize: 14 }}>
          Something went wrong while rendering the dashboard.
        </p>
        <button
          type="button"
          onClick={() => window.location.reload()}
          style={{
            padding: "8px 16px",
            borderRadius: 8,
            border: "1px solid var(--border-2)",
            background: "var(--surface-2)",
            color: "var(--text)",
            fontSize: 13,
            cursor: "pointer",
          }}
        >
          Reload dashboard
        </button>
      </div>
    );
  }
}
