import { useMemo } from "react";

import WidgetCard, { type WidgetModeOption } from "./WidgetCard";
import WidgetTable from "./WidgetTable";
import { BAR_ICON, TABLE_ICON } from "./modeIcons";
import styles from "./WidgetCard.module.scss";
import type { TrendingCourse } from "../../types/dashboard";

type Props = {
  data: TrendingCourse[];
  mode: string;
  onModeChange: (mode: string) => void;
};

type TrendingRow = {
  name: string;
  count: number;
};

const modeOptions: WidgetModeOption[] = [
  { key: "bar", label: "Bars", icon: BAR_ICON },
  { key: "table", label: "Table", icon: TABLE_ICON },
];

export default function TrendingContentWidget({ data, mode, onModeChange }: Props) {
  const rows = useMemo<TrendingRow[]>(
    () =>
      (Array.isArray(data) ? data : []).map((item) => ({
        name: String(item.title ?? "—"),
        count: Number(item.enrollments ?? 0),
      })),
    [data],
  );

  const maxCount = useMemo(
    () => rows.reduce((max, item) => Math.max(max, item.count), 0) || 1,
    [rows],
  );

  return (
    <WidgetCard
      title="Trending content"
      icon={(
        <svg viewBox="0 0 24 24">
          <path d="M8.5 14.5A2.5 2.5 0 0011 12c0-1.38-.5-2-1-3-1.072-2.143-.224-4.054 2-6 .5 2.5 2 4.9 4 6.5 2 1.6 3 3.5 3 5.5a7 7 0 11-14 0c0-1.153.433-2.294 1-3a2.5 2.5 0 002.5 2.5z" />
        </svg>
      )}
      modes={modeOptions}
      activeMode={mode}
      onModeChange={onModeChange}
    >
      {rows.length === 0 ? (
        <p className={styles.emptyState}>No trending content in this period.</p>
      ) : mode === "table" ? (
        <WidgetTable
          columns={["Content", "Enrolments"]}
          rows={rows.map((item) => [item.name, item.count])}
        />
      ) : (
        <div>
          {rows.map((item) => (
            <div key={item.name} className={styles.trendingRow}>
              <span className={styles.trendingName}>{item.name}</span>
              <div className={styles.trendingTrack}>
                <div
                  className={styles.trendingFill}
                  style={{ width: `${Math.round((item.count / maxCount) * 100)}%` }}
                />
              </div>
              <span className={styles.trendingCount}>{item.count}</span>
            </div>
          ))}
        </div>
      )}
    </WidgetCard>
  );
}
