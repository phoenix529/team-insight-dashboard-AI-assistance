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
import { CHART_BLUE, CHART_PURPLE } from "./chartPalette";
import styles from "./WidgetCard.module.scss";
import type { CompletionWeek } from "../../types/dashboard";

type Props = {
  data: CompletionWeek[];
  mode: string;
  onModeChange: (mode: string) => void;
};

const modeOptions: WidgetModeOption[] = [
  { key: "line", label: "Line", icon: LINE_ICON },
  { key: "bar", label: "Bar", icon: BAR_ICON },
  { key: "table", label: "Table", icon: TABLE_ICON },
];

export default function CompletionRateWidget({ data, mode, onModeChange }: Props) {
  const rows = useMemo(
    () =>
      (Array.isArray(data) ? data : []).map((item, index) => {
        const week = item.week ? String(item.week).slice(5) : `W${index + 1}`;
        return {
          week,
          human: Number(item.human ?? 0),
          ai: Number(item.ai ?? 0),
        };
      }),
    [data],
  );

  const legend = (
    <>
      <LegendItem color={CHART_BLUE} label="Human" />
      <LegendItem color={CHART_PURPLE} label="AI Agents" />
    </>
  );

  return (
    <WidgetCard
      title="Completion rate"
      icon={(
        <svg viewBox="0 0 24 24">
          <polyline points="23 6 13.5 15.5 8.5 10.5 1 18" />
          <polyline points="17 6 23 6 23 12" />
        </svg>
      )}
      modes={modeOptions}
      activeMode={mode}
      onModeChange={onModeChange}
      legend={legend}
    >
      {rows.length === 0 ? (
        <p className={styles.emptyState}>No completions in this period.</p>
      ) : mode === "table" ? (
        <WidgetTable
          columns={["Week", "Human", "AI Agents"]}
          rows={rows.map((row) => [row.week, row.human, row.ai])}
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
                <Line type="monotone" dataKey="human" stroke={CHART_BLUE} strokeWidth={2} dot={{ r: 3 }} />
                <Line
                  type="monotone"
                  dataKey="ai"
                  stroke={CHART_PURPLE}
                  strokeWidth={2}
                  strokeDasharray="5 4"
                  dot={{ r: 3 }}
                />
              </LineChart>
            ) : (
              <BarChart data={rows}>
                <CartesianGrid stroke="var(--grid-line)" />
                <XAxis dataKey="week" tick={{ fill: "var(--text-faint)", fontSize: 11 }} />
                <YAxis tick={{ fill: "var(--text-faint)", fontSize: 11 }} />
                <Tooltip />
                <Bar dataKey="human" fill={CHART_BLUE} radius={[4, 4, 0, 0]} />
                <Bar dataKey="ai" fill={CHART_PURPLE} radius={[4, 4, 0, 0]} />
              </BarChart>
            )}
          </ResponsiveContainer>
        </div>
      )}
    </WidgetCard>
  );
}
