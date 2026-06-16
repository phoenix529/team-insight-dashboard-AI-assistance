import styles from "./DashboardShell.module.scss";
import type { CustomRange, PeriodKey } from "../types/dashboard";
import { useAuth } from "../auth/useAuth";

type Props = {
  period: PeriodKey;
  onPeriodChange: (nextPeriod: PeriodKey) => void;
  customRange: CustomRange;
  onCustomRangeChange: (nextRange: CustomRange) => void;
  onOpenSidebar: () => void;
  onToggleTheme: () => void;
};

export default function Header({
  period,
  onPeriodChange,
  customRange,
  onCustomRangeChange,
  onOpenSidebar,
  onToggleTheme,
}: Props) {
  const { user, logout } = useAuth();

  return (
    <header className={styles.topbar}>
      <div className={styles.topbarHeadingWrap}>
        <button
          type="button"
          className={`${styles.iconButton} ${styles.hamburger}`}
          aria-label="Open menu"
          onClick={onOpenSidebar}
        >
          <svg className={styles.icon} viewBox="0 0 24 24">
            <line x1="3" y1="6" x2="21" y2="6" />
            <line x1="3" y1="12" x2="21" y2="12" />
            <line x1="3" y1="18" x2="21" y2="18" />
          </svg>
        </button>

        <div>
          <h1 className={styles.topbarTitle}>Insights Dashboard</h1>
          <p className={styles.topbarSubtitle}>
            Team analytics · Learning, Skills &amp; AI Agent Fleet
          </p>
        </div>
      </div>

      <div className={styles.topbarRight}>
        <button
          type="button"
          className={styles.iconButton}
          aria-label="Toggle dark/light mode"
          title="Toggle theme"
          onClick={onToggleTheme}
        >
          <svg className={`${styles.icon} ${styles.themeIconMoon}`} viewBox="0 0 24 24">
            <path d="M21 12.79A9 9 0 1 1 11.21 3 7 7 0 0 0 21 12.79z" />
          </svg>
          <svg className={`${styles.icon} ${styles.themeIconSun}`} viewBox="0 0 24 24">
            <circle cx="12" cy="12" r="4" />
            <line x1="12" y1="2" x2="12" y2="5" />
            <line x1="12" y1="19" x2="12" y2="22" />
            <line x1="2" y1="12" x2="5" y2="12" />
            <line x1="19" y1="12" x2="22" y2="12" />
            <line x1="4.93" y1="4.93" x2="7.05" y2="7.05" />
            <line x1="16.95" y1="16.95" x2="19.07" y2="19.07" />
            <line x1="4.93" y1="19.07" x2="7.05" y2="16.95" />
            <line x1="16.95" y1="7.05" x2="19.07" y2="4.93" />
          </svg>
        </button>

        <select
          className={styles.periodSelect}
          value={period}
          aria-label="Select period"
          onChange={(event) =>
            onPeriodChange(event.target.value as PeriodKey)
          }
        >
          <option value="month">This month</option>
          <option value="quarter">This quarter</option>
          <option value="ytd">Year to date</option>
          <option value="custom">Custom range...</option>
        </select>

        <button type="button" className={styles.exportButton} disabled title="Export coming soon">
          ↓ Export
        </button>

        {user ? (
          <button
            type="button"
            className={styles.exportButton}
            onClick={() => {
              void logout();
            }}
            title={`Sign out ${user.name}`}
          >
            Sign out
          </button>
        ) : null}

        {period === "custom" ? (
          <div className={styles.customRangeGroup}>
            <label className={styles.dateLabel}>
              From
              <input
                className={styles.dateInput}
                type="date"
                aria-label="Start date"
                value={customRange.startDate}
                onChange={(event) =>
                  onCustomRangeChange({
                    ...customRange,
                    startDate: event.target.value,
                  })
                }
              />
            </label>
            <label className={styles.dateLabel}>
              To
              <input
                className={styles.dateInput}
                type="date"
                aria-label="End date"
                value={customRange.endDate}
                min={customRange.startDate || undefined}
                onChange={(event) =>
                  onCustomRangeChange({
                    ...customRange,
                    endDate: event.target.value,
                  })
                }
              />
            </label>
          </div>
        ) : null}
      </div>
    </header>
  );
}