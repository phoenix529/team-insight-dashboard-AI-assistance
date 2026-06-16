# Team Insights Dashboard

A full-stack **Team Insights Dashboard** for an L&D Manager: team analytics, learning
insights, skills intelligence, trending content, and a unified view of the human workforce
and an AI agent fleet. All data is served from PostgreSQL via a Laravel API and consumed by
a React/TypeScript frontend.

- **Backend:** PHP 8.5 · Laravel 13 · PostgreSQL · Sanctum (token auth)
- **Frontend:** React · TypeScript · Vite · Recharts · SCSS Modules
- **Reference UI:** built from a static design reference (not included in this repo)

> See [`ARCHITECTURE.md`](ARCHITECTURE.md) for design decisions and trade-offs,
> [`docs/api.md`](docs/api.md) for the API reference, [`docs/erd.md`](docs/erd.md) for the
> schema, and [`AI_WORKFLOW.md`](AI_WORKFLOW.md) for how AI tooling was used.

---

## Prerequisites

| Tool | Version |
|---|---|
| PHP | 8.5 |
| Composer | 2.x |
| PostgreSQL | 15+ |
| Node.js | 20+ |
| npm | 10+ |

A running PostgreSQL with a database and user the app can connect to (defaults below).

---

## Quick start — Docker (recommended, one command)

With Docker Desktop running, from the repo root:

```bash
docker compose up --build
```

This starts three containers — **PostgreSQL**, the **Laravel API** (which migrates and
seeds itself on boot), and the **Vite frontend** — and wires them together. When the logs
settle, open **http://localhost:5173** and sign in with the demo credentials below.

- App: http://localhost:5173 · API: http://localhost:8000 · Postgres: host port **5433**
- To enable the chat assistant, export a key before starting: `LLM_API_KEY=sk-... docker compose up --build`
- Stop with `Ctrl-C`; `docker compose down -v` also removes the seeded database volume.

> Stop any local servers first if ports 5173/8000 are in use.

## Quick start — local (without Docker)

A helper script provisions everything (composer install, env, key, migrate + seed,
npm install). From the repo root:

```bash
bash scripts/setup.sh
```

On Windows, use the PowerShell equivalent instead:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/setup.ps1
```

Then run the two dev servers in separate terminals:

```bash
# Terminal 1 — API on http://127.0.0.1:8000
cd backend && php artisan serve

# Terminal 2 — app on http://localhost:5173 (proxies /api → 8000)
cd frontend && npm run dev
```

Open **http://localhost:5173** and sign in with the demo credentials below.

### Demo credentials

| Email | Password |
|---|---|
| `manager@example.com` | `password` |

Only `manager` accounts can sign in. All 60 seeded team members use the password
`password` but are not permitted to log in (single-role requirement).

---

## Manual setup

### 1. Database

```sql
-- CREATEDB lets the same user own the test database later; making the user
-- the database OWNER matters on PostgreSQL 15+, where GRANT ON DATABASE no
-- longer implies rights on the public schema.
CREATE USER insights_user WITH PASSWORD 'admin123' CREATEDB;
CREATE DATABASE insights_dashboard OWNER insights_user;
```

### 2. Backend

```bash
cd backend
cp .env.example .env          # then set DB_* and (optionally) LLM_API_KEY
composer install
php artisan key:generate
php artisan migrate --seed     # builds schema + seeds ~6 months of data
php artisan serve              # http://127.0.0.1:8000
```

Key environment variables (`backend/.env`):

| Var | Purpose |
|---|---|
| `DB_CONNECTION=pgsql`, `DB_HOST`, `DB_PORT`, `DB_DATABASE`, `DB_USERNAME`, `DB_PASSWORD` | Postgres connection |
| `LLM_API_KEY` | OpenAI-compatible key for the chat assistant. **Leave blank to run without the assistant** (it returns a clear 502). No secret is committed. |
| `LLM_BASE_URL`, `LLM_MODEL`, `LLM_TEMPERATURE`, `LLM_TIMEOUT` | Override the LLM endpoint/model/temperature/timeout-seconds (defaults `https://api.openai.com/v1`, `gpt-4o-mini`, `0.2`, `25`). |
| `FRONTEND_URL` | Origin allowed by CORS when serving the SPA from a different host (default `http://localhost:5173`). |

### 3. Frontend

```bash
cd frontend
npm install
npm run dev                    # http://localhost:5173
```

The Vite dev server proxies `/api` to `http://127.0.0.1:8000`, so no frontend env is needed
for local development.

---

## Database

- Schema is defined entirely as **Laravel migrations** (`backend/database/migrations`).
- **Seeders** (`backend/database/seeders`) populate ≥ 60 users, 25 courses, 8 skills,
  6 AI agents, and ~6 months of enrolments, learning activity, skill assessments, and
  agent tasks — enough to make every widget and KPI meaningful, including overdue items.
- Re-seed at any time with `php artisan migrate:fresh --seed`.
- A pre-seeded **plain-SQL dump** ships at [`db/database.sql`](db/database.sql)
  (plain format so it restores on any PostgreSQL version). Restore it with:

  ```bash
  psql -U insights_user -h 127.0.0.1 -d insights_dashboard -f db/database.sql
  ```

See [`docs/erd.md`](docs/erd.md) for the ERD.

---

## Testing

The strategy targets the **correctness-critical, easy-to-regress** areas — auth,
team-scoping, and the KPI maths — rather than chasing a coverage number.

| Layer | Framework | Covered |
|---|---|---|
| Backend feature | PHPUnit | Auth (401/422, manager-only, token revoke on logout, denied-login audit); **team-scoping** (fleet + KPIs never leak another team); manager-role middleware (member token → 403); KPI shape + delta/sentiment (overdue-up = bad, `New`, `—`); **period boundaries** (half-open `[start, end)` — boundary rows count exactly once); all four insight rules incl. below-threshold silence; AI-task KPI + completion series; metric edges (outlier trim, completion cap); period/preference validation; assistant chat (auth, validation, context size cap, no-key 502, mocked happy path — tests never call a real LLM). |
| Backend unit | PHPUnit | `Period` resolver windows (month/quarter/ytd/custom, half-open & contiguous). |
| Frontend | Vitest + Testing Library | KPI value formatting + delta arrows; widget chart/table toggle, empty state, and mode-change callback; auth session expiry (401 clears token, network errors don't, `auth:unauthorized` handling); dashboard load orchestration (partial-failure banner vs full-page error). |


### Running the suites

```bash
# Backend — runs against a dedicated Postgres test DB (insights_dashboard_test)
cd backend
createdb -O insights_user insights_dashboard_test   # once; the app user must own it
php artisan test                   # 44 tests

# Frontend
cd frontend
npm run test                       # vitest run
```

> Signal tracked: green-rate on the team-scoping and KPI feature tests — these guard the two
> highest-risk behaviours (data isolation and metric maths).

---

## Assumptions & Decisions

- **Humans vs AI agents are separate tables.** The brief refers to `kind='human'`/`'ai'`;
  this is modelled as `users` (humans) and `agents` (AI) rather than one polymorphic table.
- **Team scoping = single `team_id`.** A manager sees exactly their team's users and agents.
- **Period comparison:** named periods (month/quarter) compare to the *full* preceding
  calendar period; `ytd`/`custom` compare to an *equal-length* preceding window.
- **Avg time/course** uses `enrollments.hours_spent` (added via migration + seeded),
  trimmed at the 99th percentile to avoid idle-session skew.
- **Trending content** is proxied by enrolment volume per course (no content-view
  events exist in the dataset).
- **Assistant** is a real LLM call; with no `LLM_API_KEY` it degrades to a clear 502 rather
  than a fake response.