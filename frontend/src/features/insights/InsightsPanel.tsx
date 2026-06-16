import styles from "./InsightsPanel.module.scss";
import type { Insight } from "../../types/dashboard";

type Props = {
  data?: Insight[];
  onOpenDetail: (insightId: string) => void;
};

function severityClass(severity: Insight["severity"]) {
  if (severity === "high") {
    return styles.high;
  }
  if (severity === "medium") {
    return styles.medium;
  }
  return styles.low;
}

export default function InsightsPanel({
  data,
  onOpenDetail,
}: Props) {
  const resolvedInsights = (Array.isArray(data) ? data : []).filter(
    (item) => typeof item.message === "string" && item.message.trim() !== "",
  );

  return (
    <section className={styles.panel}>
      <div className={styles.header}>
        <svg className={styles.icon} viewBox="0 0 24 24">
          <polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2" />
        </svg>
        <h2 className={styles.title}>Actionable insights</h2>
        <span className={styles.badgeRuleBased}>RULE-BASED</span>
        {resolvedInsights.length > 0 ? (
          <span className={styles.badgeNew}>{resolvedInsights.length} active</span>
        ) : null}
      </div>

      <div className={styles.list}>
        {resolvedInsights.length === 0 ? (
          <div className={styles.empty}>
            No actionable insights for this team and period.
          </div>
        ) : (
          resolvedInsights.map((item) => (
            <div key={item.id} className={styles.row}>
              <span className={`${styles.severityDot} ${severityClass(item.severity)}`} />
              <div className={styles.content}>
                <div className={styles.text}>{item.message}</div>
                <div className={styles.action}>{item.action} →</div>
              </div>
              <button type="button" className={styles.digButton} onClick={() => onOpenDetail(item.id)}>
                Dig deeper →
              </button>
            </div>
          ))
        )}
      </div>
    </section>
  );
}
