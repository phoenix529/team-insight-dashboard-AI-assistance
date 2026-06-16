# Development log

This is a development log, not a release changelog — there are no versioned releases.
Rough order I worked in over the week, just how the build came together.

- Reviewed the starter repo against the brief. Main gaps: no auth, no team scoping, KPIs were stubs.
- Set up the Eloquent models and relationships; removed a duplicate `Enrollment` model.
- Added Sanctum token auth (manager-only login) and locked down all the API routes.
- Built the KPI engine — a `Period` helper for the date windows and `KpiService` for the six
  KPIs (current vs previous period, delta, and good/bad direction).
- Added rule-based insights and made the dashboard/fleet/widget endpoints team-scoped.
- Wrote the seeders: ~6 months of data including overdue items, skill assessments and agent tasks.
- Frontend: login + token handling, KPI cards, insights panel, fleet, and the bottom panels.
- Hooked the four chart widgets up to live data; chart type now persists per user.
- Chased down duplicate/racey dashboard requests and fixed them with an `AbortController`.
- Added Docker Compose (db + API + web) so the whole thing runs with one command.
- Tests: PHPUnit for auth, team scoping, KPIs and periods; Vitest for the KPI/widget UI.
- Pinned the frontend toolchain to the required versions and added the hybrid styling
  (Tailwind + styled-components + SCSS Modules).
- Wrote the docs — README, architecture notes, API reference, ERD, and a DB dump.

Hardening passes after the first submission review:

- Cleaned editor/build artifacts, removed Laravel
  skeleton leftovers and dead schema, rotated the app key, and re-synced lockfiles.
- Fixed period-boundary double counting (half-open windows everywhere), added the
  missing query indexes plus an enrolment uniqueness constraint, and typed the
  entire frontend API boundary.
- Security round: manager-role middleware on every data route, 24-hour token
  expiry, LLM context size cap, CORS/env fixes, denied-login audit logging.
- Honest-metrics round: no-data windows no longer read as "0% completion",
  the avg-time outlier trim no longer biases small samples, and "due today"
  is no longer overdue.
- Extracted DashboardWidgetService (thin controllers), shared widget
  table/icons/palette components, and grew the suites to 44 backend /
  24 frontend tests with Pint and ESLint kept clean.