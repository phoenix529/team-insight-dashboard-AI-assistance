import type { ReactNode } from "react";

import styles from "./WidgetCard.module.scss";

export type WidgetModeOption = {
  key: string;
  label: string;
  icon: ReactNode;
};

type Props = {
  title: string;
  icon: ReactNode;
  modes: WidgetModeOption[];
  activeMode: string;
  onModeChange: (mode: string) => void;
  legend?: ReactNode;
  children: ReactNode;
};

export function LegendItem({ color, label }: { color: string; label: string }) {
  return (
    <span className={styles.legendItem}>
      <span className={styles.legendSwatch} style={{ background: color }} />
      {label}
    </span>
  );
}

export default function WidgetCard({
  title,
  icon,
  modes,
  activeMode,
  onModeChange,
  legend,
  children,
}: Props) {
  return (
    <section className={styles.widget}>
      <div className={styles.head}>
        <span className={styles.title}>
          <span className={styles.titleIcon}>{icon}</span>
          {title}
        </span>
        <div className={styles.controls}>
          {modes.map((mode) => (
            <button
              key={mode.key}
              type="button"
              className={`${styles.controlBtn} ${activeMode === mode.key ? styles.controlBtnActive : ""}`}
              aria-pressed={activeMode === mode.key}
              aria-label={mode.label}
              title={mode.label}
              onClick={() => onModeChange(mode.key)}
            >
              <span className={styles.controlIcon}>{mode.icon}</span>
            </button>
          ))}
        </div>
      </div>

      {legend ? <div className={styles.legendRow}>{legend}</div> : null}

      {children}
    </section>
  );
}