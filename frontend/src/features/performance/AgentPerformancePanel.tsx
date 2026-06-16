import { useMemo } from "react";

import { StatusDot } from "../../components/StatusDot";
import styles from "./AgentPerformancePanel.module.scss";
import type { FleetMember } from "../../types/dashboard";

type Props = {
  agents: FleetMember[];
  onViewAll: () => void;
};

export default function AgentPerformancePanel({ agents, onViewAll }: Props) {
  const topAgents = useMemo(
    () =>
      [...agents]
        .sort((a, b) => (b.tasks ?? 0) - (a.tasks ?? 0))
        .slice(0, 3),
    [agents],
  );

  return (
    <section className={styles.panel}>
      <div className={styles.head}>
        <span className={styles.title}>
          <svg className={styles.icon} viewBox="0 0 24 24">
            <rect x="2" y="3" width="20" height="14" rx="2" />
            <path d="M8 21h8M12 17v4" />
          </svg>
          AI agent performance
        </span>
        <button type="button" className={styles.button} onClick={onViewAll}>
          View all →
        </button>
      </div>

      {topAgents.length === 0 ? (
        <p className={styles.empty}>No AI agents in this team.</p>
      ) : (
        topAgents.map((agent) => (
          <div key={agent.id} className={styles.row}>
            <span className={styles.left}>
              <StatusDot $status={agent.status} />
              {agent.name}
            </span>
            <span className={styles.count}>{agent.tasks ?? 0} tasks</span>
          </div>
        ))
      )}
    </section>
  );
}
