import { useMemo } from "react";

import { CHART_GREEN, CHART_RED } from "../charts/chartPalette";
import styles from "./SkillIntelligencePanel.module.scss";
import type { SkillCoverage } from "../../types/dashboard";

type Props = {
  data: SkillCoverage[];
  onOpenFullReport: () => void;
};

type SkillChip = {
  name: string;
  strong: boolean;
};

// Skills at or above this coverage score are considered a team strength.
export const SKILL_STRENGTH_THRESHOLD = 70;

export default function SkillIntelligencePanel({ data, onOpenFullReport }: Props) {
  const chips = useMemo<SkillChip[]>(
    () =>
      (Array.isArray(data) ? data : []).map((item) => ({
        name: String(item.skill ?? "—"),
        strong: Number(item.coverage ?? 0) >= SKILL_STRENGTH_THRESHOLD,
      })),
    [data],
  );

  return (
    <section className={styles.panel}>
      <div className={styles.head}>
        <span className={styles.title}>
          <svg className={styles.icon} viewBox="0 0 24 24">
            <path d="M12 2a2 2 0 012 2c0 .74-.4 1.39-1 1.73V7h1a7 7 0 017 7h1a1 1 0 011 1v3a1 1 0 01-1 1h-1a7 7 0 01-7 7H9a7 7 0 01-7-7H1a1 1 0 01-1-1v-3a1 1 0 011-1h1a7 7 0 017-7h1V5.73A2 2 0 0110 4a2 2 0 012-2z" />
            <circle cx="7.5" cy="14.5" r="1.5" />
            <circle cx="16.5" cy="14.5" r="1.5" />
          </svg>
          Team skill intelligence
        </span>
        <button type="button" className={styles.button} onClick={onOpenFullReport}>
          Full report →
        </button>
      </div>

      {chips.length === 0 ? (
        <p className={styles.empty}>No skill data for this period.</p>
      ) : (
        <div className={styles.chips}>
          {chips.map((skill) => (
            <span
              key={skill.name}
              className={`${styles.chip} ${skill.strong ? styles.strong : styles.gap}`}
            >
              {skill.name}
            </span>
          ))}
        </div>
      )}

      <div className={styles.legend}>
        <span className={styles.legendItem}>
          <span className={styles.dot} style={{ background: CHART_GREEN }} />
          Strong
        </span>
        <span className={styles.legendItem}>
          <span className={styles.dot} style={{ background: CHART_RED }} />
          Gap
        </span>
      </div>
    </section>
  );
}
