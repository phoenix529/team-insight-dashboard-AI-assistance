/** Single place to swap in a real log sink (Sentry etc.) without touching call sites. */
export const logger = {
  warn(message: string, context?: unknown): void {
    console.warn(`[dashboard] ${message}`, context ?? "");
  },
  error(message: string, context?: unknown): void {
    console.error(`[dashboard] ${message}`, context ?? "");
  },
};
