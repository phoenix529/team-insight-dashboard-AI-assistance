import styles from "./WidgetCard.module.scss";

type Props = {
  columns: string[];
  rows: (string | number)[][];
};

/** Cells render as-is, so callers pre-format values (e.g. the '%' suffix). */
export default function WidgetTable({ columns, rows }: Props) {
  return (
    <table className={styles.table}>
      <thead>
        <tr>
          {columns.map((column) => (
            <th key={column} scope="col">{column}</th>
          ))}
        </tr>
      </thead>
      <tbody>
        {rows.map((row, rowIndex) => (
          <tr key={rowIndex}>
            {row.map((cell, cellIndex) => (
              <td key={cellIndex}>{cell}</td>
            ))}
          </tr>
        ))}
      </tbody>
    </table>
  );
}
