import { useMemo, useState } from "react";

import styles from "./FleetPanel.module.scss";
import type { FleetMember } from "../../types/dashboard";

type Props = {
  data?: FleetMember[];
};

const filterOptions = [
  { key: "all", label: "All" },
  { key: "human", label: "Human" },
  { key: "ai", label: "AI Agents" },
] as const;

type FilterKey = (typeof filterOptions)[number]["key"];

function statusClass(status: string) {
  const normalized = status.toLowerCase();
  if (normalized === "online") {
    return styles.online;
  }
  if (normalized === "idle") {
    return styles.idle;
  }
  return styles.offline;
}

export default function FleetPanel({ data }: Props) {
  const [filter, setFilter] = useState<FilterKey>("all");

  const members = useMemo<FleetMember[]>(
    () => (Array.isArray(data) ? data : []),
    [data],
  );

  const visibleMembers = useMemo(() => {
    if (filter === "all") {
      return members;
    }
    return members.filter((member) => member.type === filter);
  }, [filter, members]);

  return (
    <section>
      <div className={styles.head}>
        <div className={styles.sectionLabel}>Workforce &amp; AI Agent Fleet</div>
        <div className={styles.headRight}>
          <div className={styles.statusLegend} aria-label="Status legend">
            <span className={styles.statusItem}>
              <span className={`${styles.statusDot} ${styles.online}`} />Online
            </span>
            <span className={styles.statusItem}>
              <span className={`${styles.statusDot} ${styles.idle}`} />Idle
            </span>
            <span className={styles.statusItem}>
              <span className={`${styles.statusDot} ${styles.offline}`} />Offline
            </span>
          </div>

          <div className={styles.pillGroup}>
            {filterOptions.map((option) => (
              <button
                key={option.key}
                type="button"
                className={`${styles.pillButton} ${filter === option.key ? styles.pillActive : ""}`}
                onClick={() => setFilter(option.key)}
              >
                {option.label}
              </button>
            ))}
          </div>
        </div>
      </div>

      <div className={styles.grid}>
        {visibleMembers.length === 0 ? (
          <div className={styles.empty}>
            No workforce or AI agents to show for this team yet.
          </div>
        ) : (
          visibleMembers.map((member) => (
          <article key={member.name} className={styles.card}>
            <div className={`${styles.iconWrap} ${member.type === "ai" ? styles.ai : styles.human}`}>
              {member.type === "ai" ? (
                <svg className={styles.icon} viewBox="0 0 24 24">
                  <rect x="2" y="3" width="20" height="14" rx="2" />
                  <path d="M8 21h8M12 17v4" />
                </svg>
              ) : (
                <svg className={styles.icon} viewBox="0 0 24 24">
                  <path d="M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2" />
                  <circle cx="12" cy="7" r="4" />
                </svg>
              )}
            </div>

            <div>
              <div className={styles.name}>{member.name}</div>
              <div className={styles.sub}>
                <span className={`${styles.memberDot} ${statusClass(member.status)}`} />
                {member.role}
                {member.tasks !== null ? ` · ${member.tasks} tasks` : ""}
              </div>
            </div>
          </article>
          ))
        )}
      </div>
    </section>
  );
}
