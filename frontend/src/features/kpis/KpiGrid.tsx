import KpiCard from "./KpiCard";
import styles from "./KpiGrid.module.scss";
import {
  CHART_AMBER,
  CHART_BLUE,
  CHART_GREEN,
  CHART_PURPLE,
  CHART_RED,
} from "../charts/chartPalette";
import type { KpiTile } from "../../types/dashboard";

type Props = {
  tiles: KpiTile[];
};

const ACCENTS: Record<string, string> = {
  active_learners: CHART_BLUE,
  avg_completion: CHART_GREEN,
  skills_assessed: CHART_PURPLE,
  ai_tasks_done: CHART_AMBER,
  avg_time_course: CHART_GREEN,
  overdue_items: CHART_RED,
};

function formatValue(tile: KpiTile): string {
  switch (tile.format) {
    case "percent":
      return `${Math.round(tile.value)}%`;
    case "hours":
      return `${tile.value}h`;
    case "thousands":
    case "integer":
    default:
      return tile.value.toLocaleString();
  }
}

export default function KpiGrid({ tiles }: Props) {
  return (
    <div className={styles.grid}>
      {tiles.map((tile) => (
        <KpiCard
          key={tile.key}
          title={tile.label}
          value={formatValue(tile)}
          delta={tile.delta.display}
          direction={tile.delta.direction}
          sentiment={tile.delta.sentiment}
          accentColor={ACCENTS[tile.key] ?? CHART_BLUE}
        />
      ))}
    </div>
  );
}
