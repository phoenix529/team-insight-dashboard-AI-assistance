import { useMemo } from "react";

import {
  ResponsiveContainer,
  BarChart,
  Bar,
  LineChart,
  Line,
  XAxis,
  YAxis,
  Tooltip,
  CartesianGrid,
} from "recharts";

import WidgetCard, { LegendItem, type WidgetModeOption } from "./WidgetCard";
import WidgetTable from "./WidgetTable";
import { BAR_ICON, LINE_ICON, TABLE_ICON } from "./modeIcons";
import { CHART_BLUE, CHART_GREEN, CHART_PURPLE } from "./chartPalette";
import styles from "./WidgetCard.module.scss";
import type { ActivityWeek } from "../../types/dashboard";

type Props = {
  data: ActivityWeek[];
  mode: string;
  onModeChange: (mode: string) => void;
};

type ChartRow = {
  week: string;
  sessions: number;
  completions: number;
  assessments: number;
};

const modeOptions: WidgetModeOption[] = [
  { key: "bar", label: "Bar", icon: BAR_ICON },
  { key: "line", label: "Line", icon: LINE_ICON },
  { key: "table", label: "Table", icon: TABLE_ICON },
];

export default function LearningActivityWidget({ data, mode, onModeChange }: Props) {
  const rows = useMemo<ChartRow[]>(
    () =>
      (Array.isArray(data) ? data : []).map((item, index) => {
        const week = item.week ? String(item.week).slice(5) : `W${index + 1}`;
        return {
          week,
          sessions: Number(item.sessions ?? 0),
          completions: Number(item.completions ?? 0),
          assessments: Number(item.assessments ?? 0),
        };
      }),
    [data],
  );

  const legend = (
    <>
      <LegendItem color={CHART_BLUE} label="Sessions" />
      <LegendItem color={CHART_GREEN} label="Completions" />
      <LegendItem color={CHART_PURPLE} label="Assessments" />
    </>
  );

  return (
    <WidgetCard
      title="Learning activity"
      icon={(
        <svg viewBox="0 0 24 24">
          <polyline points="22 12 18 12 15 21 9 3 6 12 2 12" />
        </svg>
      )}
      modes={modeOptions}
      activeMode={mode}
      onModeChange={onModeChange}
      legend={legend}
    >
      {rows.length === 0 ? (
        <p className={styles.emptyState}>No learning activity in this period.</p>
      ) : mode === "table" ? (
        <WidgetTable
          columns={["Week", "Sessions", "Completions", "Assessments"]}
          rows={rows.map((row) => [row.week, row.sessions, row.completions, row.assessments])}
        />
      ) : (
        <div className={styles.chartWrap}>
          <ResponsiveContainer width="100%" height="100%">
            {mode === "line" ? (
              <LineChart data={rows}>
                <CartesianGrid stroke="var(--grid-line)" />
                <XAxis dataKey="week" tick={{ fill: "var(--text-faint)", fontSize: 11 }} />
                <YAxis tick={{ fill: "var(--text-faint)", fontSize: 11 }} />
                <Tooltip />
                <Line type="monotone" dataKey="sessions" stroke={CHART_BLUE} strokeWidth={2} dot={{ r: 3 }} />
                <Line type="monotone" dataKey="completions" stroke={CHART_GREEN} strokeWidth={2} dot={{ r: 3 }} />
                <Line type="monotone" dataKey="assessments" stroke={CHART_PURPLE} strokeWidth={2} dot={{ r: 3 }} />
              </LineChart>
            ) : (
              <BarChart data={rows}>
                <CartesianGrid stroke="var(--grid-line)" />
                <XAxis dataKey="week" tick={{ fill: "var(--text-faint)", fontSize: 11 }} />
                <YAxis tick={{ fill: "var(--text-faint)", fontSize: 11 }} />
                <Tooltip />
                <Bar dataKey="sessions" fill={CHART_BLUE} radius={[4, 4, 0, 0]} />
                <Bar dataKey="completions" fill={CHART_GREEN} radius={[4, 4, 0, 0]} />
                <Bar dataKey="assessments" fill={CHART_PURPLE} radius={[4, 4, 0, 0]} />
              </BarChart>
            )}
          </ResponsiveContainer>
        </div>
      )}
    </WidgetCard>
  );
}
