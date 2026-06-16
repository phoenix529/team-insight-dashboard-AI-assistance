# Architecture

## Overview

```
┌──────────────────────────┐         ┌───────────────────────────────┐
│  React + TypeScript (Vite)│  HTTP   │       Laravel 13 API          │
│                          │  /api   │                               │
│  AuthProvider (token)    │ ───────▶│  Sanctum auth:sanctum         │
│  DashboardPage           │  Bearer │  ├─ AuthController            │
│   ├─ KPI grid            │         │  ├─ DashboardController       │
│   ├─ Insights + modals   │         │  │    └─ KpiService           │
│   ├─ 4 chart widgets     │         │  │    └─ InsightService       │
│                          │         │  │   └─ DashboardWidgetService│
│   ├─ Fleet + filters     │         │  │    └─ Period (support)     │
│   ├─ Bottom grid + modals│         │  ├─ PreferenceController      │
│   └─ Assistant (chat)    │         │  └─ AssistantController       │
└──────────────────────────┘         │        └─ LlmChatService ──▶ LLM
                                      │                               │
                                      │      Eloquent ORM             │
                                      └──────────────┬────────────────┘
                                                     ▼
                                            PostgreSQL 15+
```

The frontend never talks to the database directly — all data comes from a team-scoped
Laravel endpoint. The Vite dev server proxies `/api` to `127.0.0.1:8000`.

## Backend

### Request → response flow
`routes/api.php` groups everything except login under `auth:sanctum`. Controllers stay thin
and delegate the real work to services:

- **`KpiService`** computes the six KPIs for a `Period`, each returning current + previous +
  delta + good/bad sentiment in a single round-trip.
- **`InsightService`** runs rule-based checks (overdue compliance, skill gaps, inactive
  learners, completion trend) against the team's real data and emits insights with a
  "dig deeper" detail table.
- **`DashboardWidgetService`** builds the chart/list widget payloads (weekly activity,
  skill coverage, weekly completion, trending courses, fleet) for a team and `Period`.
- **`Period`** (value object in `app/Support`) resolves a period key + optional custom
  bounds into half-open `[start, end)` current and comparison windows.

### Team scoping
Every query is filtered by the authenticated manager's `team_id` (users for human metrics,
`agents` for AI metrics). No request parameter can widen that scope, so there's no way to pull
another team's data even by accident.

### Validation & types
Request payloads are validated at the boundary with FormRequests (`LoginRequest`,
`PeriodRequest`, `PreferenceRequest`, `AssistantChatRequest`). Models declare `$fillable`,
casts, and typed relationships; controllers and services use typed signatures throughout.

### Auth
Token-based Sanctum (personal access tokens, Bearer header) rather than cookie/CSRF, which
keeps the SPA stateless and simplifies the API contract. Login is manager-only, and the
data routes (`/dashboard`, `/preferences`, `/assistant`) additionally pass an
`EnsureUserIsManager` middleware that re-verifies the role on every request (403 for
non-managers — covers tokens that outlive a demotion). Tokens expire after 24 hours
(`config/sanctum.php`); the frontend's 401 interceptor handles re-login.

## Frontend

### State & data loading
`DashboardPage` drives the data loading. A single effect (keyed on `period`/`customRange`)
fetches KPIs, activity, fleet, insights, skills, completion, and trending together with
`Promise.all`, guarded by an `AbortController` so that a period change (or React StrictMode's
double-invoke in dev) cancels the in-flight requests instead of letting a slow earlier
response overwrite newer data.
`AuthProvider` holds the token (localStorage) and validates it via `/auth/me` on load,
reacting to a global `auth:unauthorized` event raised by the axios 401 interceptor.

### Chart-type persistence
Each widget is **controlled** — `DashboardPage` owns the mode and persists changes to
`PUT /preferences/{widget}`, loading saved modes from `GET /preferences` on mount. This
satisfies the "persist per-user (DB-backed)" requirement.

### Styling — hybrid approach & rationale (per component family)

All three mandated approaches are used, each for the role it's best suited to:

| Approach | Used for | Where / why |
|---|---|---|
| **TailwindCSS** | Layout, spacing, responsive grid utilities. | The dashboard section grids (`DashboardPage`) use `grid grid-cols-… gap-… sm:/md:/xl:` utilities. `tailwind.config.ts` defines a design-token theme (colours, radii, KPI font-size) mapped to the CSS custom properties extracted from the original design reference, so utilities follow the dark/light theme. **Preflight is disabled** so Tailwind is purely additive and never resets the SCSS-styled components. |
| **styled-components** | Small, prop/runtime-driven primitives. | `StatusDot` (`src/components/StatusDot.tsx`) — a v6 transient-prop (`$status`) component whose colour comes from runtime state, used in the AI-agent-performance panel. It's the status-dot variant the brief mentions. |
| **SCSS Modules** | The larger composite components. | Co-located `*.module.scss` for the KPI card, the four widgets, the modal, fleet, insights, skill/agent panels and the layout shell, where Sass nesting plus a single global token sheet (`src/index.css`) are the most readable. |

I kept them from overlapping inside a single component: Tailwind for layout, styled-components
for the stateful bits, SCSS Modules for everything else.

## Key trade-offs

- **Two tables (users/agents) over a polymorphic `kind` column** — simpler joins and clearer
  domain modelling for this dataset, at the cost of a couple of duplicated columns (status).
- **Per-metric queries in `KpiService`** rather than one mega-query — more round-trips to
  the DB but far more readable and individually testable; all are indexed and team-scoped.
- **Trending = enrolment volume** as a proxy because no content-view events are seeded.
- **Token auth over cookie/session** — stateless and simple for an SPA; trades away
  automatic CSRF cookie handling, which isn't needed for Bearer tokens.

## What I'd change with more time

1. Add response caching / a single aggregated dashboard endpoint to cut round-trips.
2. Add separate admin and user portals for creating users.
3. Set up a CI/CD pipeline for deployments.


