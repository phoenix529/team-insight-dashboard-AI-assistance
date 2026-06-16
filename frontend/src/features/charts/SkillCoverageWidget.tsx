import { useMemo } from "react";

import {
  BarChart,
  Bar,
  XAxis,
  YAxis,
  CartesianGrid,
  PieChart,
  Pie,
  Cell,
  ResponsiveContainer,
  Tooltip,
} from "recharts";

import WidgetCard, { LegendItem, type WidgetModeOption } from "./WidgetCard";
import WidgetTable from "./WidgetTable";
import { BAR_ICON, PIE_ICON, TABLE_ICON } from "./modeIcons";
import {
  CHART_AMBER,
  CHART_BLUE,
  CHART_GREEN,
  CHART_PURPLE,
  CHART_RED,
  CHART_TEAL,
} from "./chartPalette";
import styles from "./WidgetCard.module.scss";
import type { SkillCoverage } from "../../types/dashboard";

type Props = {
  data: SkillCoverage[];
  mode: string;
  onModeChange: (mode: string) => void;
};

const colors = [CHART_BLUE, CHART_PURPLE, CHART_RED, CHART_GREEN, CHART_AMBER, CHART_TEAL];

const modeOptions: WidgetModeOption[] = [
  // The persisted preference key is "pie" even though it renders as a donut.
  { key: "pie", label: "Donut", icon: PIE_ICON },
  { key: "bar", label: "Bar", icon: BAR_ICON },
  { key: "table", label: "Table", icon: TABLE_ICON },
];

export default function SkillCoverageWidget({ data, mode, onModeChange }: Props) {
  const rows = useMemo(
    () =>
      (Array.isArray(data) ? data : []).map((item) => ({
        name: String(item.skill ?? "—"),
        value: Number(item.coverage ?? 0),
      })),
    [data],
  );

  const legend = (
    <>
      {rows.map((item, index) => (
        <LegendItem
          key={item.name}
          color={colors[index % colors.length]}
          label={item.name}
        />
      ))}
    </>
  );

  return (
    <WidgetCard
      title="Skill coverage"
      icon={(
        <svg viewBox="0 0 24 24">
          <path d="M21.21 15.89A10 10 0 118 2.83" />
          <path d="M22 12A10 10 0 0012 2v10z" />
        </svg>
      )}
      modes={modeOptions}
      activeMode={mode}
      onModeChange={onModeChange}
      legend={mode === "pie" ? legend : undefined}
    >
      {rows.length === 0 ? (
        <p className={styles.emptyState}>No skill assessments in this period.</p>
      ) : mode === "table" ? (
        <WidgetTable
          columns={["Skill Area", "Coverage"]}
          rows={rows.map((item) => [item.name, `${item.value}%`])}
        />
      ) : (
        <div className={styles.chartWrap}>
          <ResponsiveContainer width="100%" height="100%">
            {mode === "pie" ? (
              <PieChart>
                <Pie data={rows} dataKey="value" nameKey="name" outerRadius={80} innerRadius={45}>
                  {rows.map((item, index) => (
                    <Cell key={item.name} fill={colors[index % colors.length]} />
                  ))}
                </Pie>
                <Tooltip formatter={(value) => `${value}%`} />
              </PieChart>
            ) : (
              <BarChart data={rows}>
                <CartesianGrid stroke="var(--grid-line)" />
                <XAxis dataKey="name" tick={{ fill: "var(--text-faint)", fontSize: 10 }} />
                <YAxis tick={{ fill: "var(--text-faint)", fontSize: 11 }} />
                <Tooltip formatter={(value) => `${value}%`} />
                <Bar dataKey="value" radius={[4, 4, 0, 0]}>
                  {rows.map((item, index) => (
                    <Cell key={item.name} fill={colors[index % colors.length]} />
                  ))}
                </Bar>
              </BarChart>
            )}
          </ResponsiveContainer>
        </div>
      )}
    </WidgetCard>
  );
}
