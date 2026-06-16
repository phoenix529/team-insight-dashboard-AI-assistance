import styles from "./DashboardShell.module.scss";
import { useAuth } from "../auth/useAuth";
import { initialsOf } from "../auth/userDisplay";

type Props = {
  className?: string;
};

export default function Sidebar({
  className,
}: Props) {
  const { user } = useAuth();
  const name = user?.name?.trim() || "Unknown user";
  const initials = initialsOf(user?.name);
  const roleLabel = user?.role
    ? user.role.charAt(0).toUpperCase() + user.role.slice(1)
    : "Member";

  return (
    <aside className={className}>
      <div className={styles.logoWrap}>
        <div className={styles.logoMark}>
          <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#fff" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
            <rect x="3" y="3" width="7" height="7" rx="1" />
            <rect x="14" y="3" width="7" height="7" rx="1" />
            <rect x="3" y="14" width="7" height="7" rx="1" />
            <rect x="14" y="14" width="7" height="7" rx="1" />
          </svg>
        </div>
        <span className={styles.logoText}>Team Insights</span>
      </div>

      <div className={styles.navSectionLabel}>Overview</div>
      <button type="button" className={`${styles.navItem} ${styles.navItemActive}`}>
        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
          <rect x="3" y="3" width="7" height="7" rx="1" />
          <rect x="14" y="3" width="7" height="7" rx="1" />
          <rect x="3" y="14" width="7" height="7" rx="1" />
          <rect x="14" y="14" width="7" height="7" rx="1" />
        </svg>
        Dashboard
      </button>

      <div className={styles.sidebarFooter}>
        <div className={styles.profile}>
          <div className={styles.avatar}>{initials}</div>
          <div>
            <div className={styles.profileName}>{name}</div>
            <div className={styles.profileRole}>{roleLabel}</div>
          </div>
        </div>
      </div>
    </aside>
  );
}