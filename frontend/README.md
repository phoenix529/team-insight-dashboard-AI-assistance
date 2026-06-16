# Team Insights Dashboard — Frontend

React 19 + TypeScript SPA (Vite) for the Team Insights Dashboard. Talks to the
Laravel API exclusively through `src/api/dashboardApi.ts`; the dev server
proxies `/api` to `http://127.0.0.1:8000` (override with
`VITE_API_PROXY_TARGET`), so no frontend env file is needed locally.

For production builds served from a different origin than the API, set
`VITE_API_BASE_URL` at build time to the absolute API origin — it pairs with
the backend's `FRONTEND_URL` CORS setting.

> Full project setup, demo credentials, and architecture live in the
> [root README](../README.md) and [ARCHITECTURE.md](../ARCHITECTURE.md).

## Run

```bash
npm install
npm run dev        # http://localhost:5173
```

## Quality gates

```bash
npm run lint       # ESLint — zero warnings policy
npm run test       # Vitest + Testing Library
npm run build      # tsc -b (strict) + vite build
```

## Layout

| Path | Responsibility |
|---|---|
| `src/api/` | Axios client + typed API wrappers (all HTTP lives here) |
| `src/auth/` | AuthProvider, `useAuth`, token/session handling |
| `src/features/` | Domain features: kpis, charts, insights, fleet, skills, assistant, modal |
| `src/layout/` | Shell, header, sidebar |
| `src/pages/` | Page coordinators (`DashboardPage`, `LoginPage`) |
| `src/types/` | Shared API response types |
| `src/components/` | Reusable primitives (`StatusDot`, `ErrorBoundary`) |

Styling is deliberately hybrid — Tailwind utilities for layout grids,
SCSS Modules for composite components, styled-components for runtime-driven
primitives — see the rationale table in [ARCHITECTURE.md](../ARCHITECTURE.md).
