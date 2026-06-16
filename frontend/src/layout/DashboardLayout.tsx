import { useEffect, useState } from "react";

import Header from "./Header";
import Sidebar from "./Sidebar";

import styles from "./DashboardShell.module.scss";
import type {
  CustomRange,
  PeriodKey,
  ThemeMode,
} from "../types/dashboard";

type Props = {
  children: React.ReactNode;
  period: PeriodKey;
  onPeriodChange: (nextPeriod: PeriodKey) => void;
  customRange: CustomRange;
  onCustomRangeChange: (nextRange: CustomRange) => void;
};

export default function DashboardLayout({
  period,
  onPeriodChange,
  customRange,
  onCustomRangeChange,
  children,
}: Props) {
  const [isSidebarOpen, setIsSidebarOpen] = useState(false);
  const [theme, setTheme] = useState<ThemeMode>(() => {
    const savedTheme = window.localStorage.getItem("dashboard-theme");
    return savedTheme === "light" ? "light" : "dark";
  });

  useEffect(() => {
    if (theme === "light") {
      document.documentElement.setAttribute("data-theme", "light");
    } else {
      document.documentElement.removeAttribute("data-theme");
    }
    window.localStorage.setItem("dashboard-theme", theme);
  }, [theme]);

  const toggleTheme = () => {
    setTheme((current) =>
      current === "light" ? "dark" : "light",
    );
  };

  const closeSidebar = () => setIsSidebarOpen(false);

  return (
    <div className={styles.app}>
      <button
        type="button"
        className={`${styles.backdrop} ${isSidebarOpen ? styles.backdropOpen : ""}`}
        aria-label="Close menu"
        onClick={closeSidebar}
      />

      <Sidebar
        className={`${styles.sidebar} ${isSidebarOpen ? styles.sidebarOpen : ""}`}
      />

      <main className={styles.main}>
        <Header
          period={period}
          onPeriodChange={onPeriodChange}
          customRange={customRange}
          onCustomRangeChange={onCustomRangeChange}
          onOpenSidebar={() => setIsSidebarOpen(true)}
          onToggleTheme={toggleTheme}
        />

        <div
          onClick={() => {
            if (isSidebarOpen) {
              closeSidebar();
            }
          }}
      >
          {children}
        </div>
      </main>
    </div>
  );
}