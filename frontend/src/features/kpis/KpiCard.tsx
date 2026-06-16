import styles from "./KpiCard.module.scss";

type Props = {
  title: string;
  value: string | number;
  delta: string;
  direction: "up" | "down" | "flat";
  sentiment: "good" | "bad" | "neutral";
  accentColor: string;
};

const ARROW: Record<Props["direction"], string> = {
  up: "▲",
  down: "▼",
  flat: "•",
};

function toneClass(sentiment: Props["sentiment"]) {
  if (sentiment === "good") {
    return styles.up;
  }
  if (sentiment === "bad") {
    return styles.down;
  }
  return styles.neutral;
}

export default function KpiCard({
  title,
  value,
  delta,
  direction,
  sentiment,
  accentColor,
}: Props) {
  return (
    <div className={styles.card}>
      <div className={styles.topBar} style={{ background: accentColor }} />
      <div className={styles.label}>{title}</div>
      <div className={styles.value}>{value}</div>
      <div className={`${styles.delta} ${toneClass(sentiment)}`}>
        {ARROW[direction]} {delta}
      </div>
    </div>
  );
}
