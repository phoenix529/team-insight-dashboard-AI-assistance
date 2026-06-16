import type { Config } from "tailwindcss";

/**
 * Colors map to the CSS variables in src/index.css so utilities follow the
 * dark/light theme. Preflight is off: its global reset would clobber the
 * SCSS Modules styles.
 */
export default {
  content: ["./index.html", "./src/**/*.{ts,tsx}"],
  corePlugins: {
    preflight: false,
  },
  theme: {
    extend: {
      colors: {
        bg: "var(--bg)",
        surface: "var(--surface)",
        "surface-2": "var(--surface-2)",
        border: "var(--border)",
        text: {
          DEFAULT: "var(--text)",
          dim: "var(--text-dim)",
          faint: "var(--text-faint)",
        },
        accent: "var(--accent)",
        good: "var(--good)",
        warn: "var(--warn)",
        bad: "var(--bad)",
      },
      borderRadius: {
        tile: "10px",
        card: "14px",
      },
      fontSize: {
        kpi: ["22px", { lineHeight: "1.1", letterSpacing: "-0.03em" }],
      },
    },
  },
  plugins: [],
} satisfies Config;
