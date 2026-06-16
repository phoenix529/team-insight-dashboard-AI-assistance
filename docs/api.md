# API Reference

REST API for the Team Insights Dashboard. All routes are prefixed with `/api/v1`.

- **Auth:** Laravel Sanctum personal access tokens (Bearer). Send `Authorization: Bearer <token>`.
- **Format:** JSON. Always send `Accept: application/json`.
- **Authorisation:** every endpoint except `POST /auth/login` requires a valid token.
  Only users with `role = manager` can authenticate. All dashboard data is automatically
  scoped to the authenticated manager's `team_id` — there is no way to request another
  team's data.
- **Health:** `GET /` on the API host (outside the `/api/v1` prefix) returns a small JSON
  payload with the app name, status, and API base URL.

## Conventions

### Period query parameters

Endpoints that accept a reporting period take:

| Param | Values | Notes |
|---|---|---|
| `period` | `this_month` (default), `this_quarter`, `ytd`, `custom` | |
| `start` | `YYYY-MM-DD` | Required when `period=custom`. |
| `end` | `YYYY-MM-DD` | Required when `period=custom`; must be ≥ `start`. |

Named periods compare against the full preceding calendar period; `ytd`/`custom`
compare against an equal-length window immediately preceding. See `ARCHITECTURE.md`.

### Errors

| Status | Meaning |
|---|---|
| `401` | Missing/invalid/expired token. |
| `403` | Authenticated but not a manager (e.g. the account was demoted after the token was issued). Applies to all `/dashboard`, `/preferences`, and `/assistant` routes; `/auth/me` and `/auth/logout` stay accessible so the token can be identified and revoked. |
| `422` | Validation failure (e.g. bad credentials, invalid `period`). Body: `{ "message", "errors": { field: [..] } }`. |
| `429` | Rate limit hit — login is throttled to 5/min per IP, assistant chat to 20/min per user. |
| `502` | LLM provider unavailable (assistant only). |

---

## Authentication

### `POST /auth/login`
Public. Authenticates a manager and returns a token.

**Request**
```json
{ "email": "manager@example.com", "password": "password", "device_name": "dashboard-web" }
```
**Response `200`**
```json
{
  "token": "1|abcdef...",
  "user": { "id": 1, "name": "Manager User", "email": "manager@example.com",
            "role": "manager", "team_id": 1, "team": "Engineering" }
}
```
**`422`** — incorrect credentials, or the account is not a manager.

Tokens expire **24 hours** after issue; an expired token yields `401` and the
client must log in again.

### `GET /auth/me`
Returns the authenticated manager. Response: `{ "user": { ...as above } }`.

### `POST /auth/logout`
Revokes the token used for the request. Response: `{ "message": "Logged out." }`.

---

## Dashboard

### `GET /dashboard/kpis`
Six KPI tiles for the period, each with current + previous-period value, delta, and
good/bad sentiment.

**Example:** `GET /dashboard/kpis?period=ytd`
```json
{
  "period": {
    "key": "ytd", "label": "Year to date",
    "current_start": "2026-01-01T00:00:00+00:00", "current_end": "2026-06-03T...",
    "previous_start": "2025-...", "previous_end": "2026-01-01T00:00:00+00:00"
  },
  "kpis": [
    {
      "key": "active_learners", "label": "Active learners", "format": "integer",
      "value": 18, "previous": 18,
      "delta": { "display": "0", "value": 0, "percent": 0, "direction": "flat", "sentiment": "neutral" }
    },
    {
      "key": "overdue_items", "label": "Overdue items", "format": "integer",
      "value": 22, "previous": 0,
      "delta": { "display": "New", "value": 22, "percent": null, "direction": "up", "sentiment": "bad" }
    }
    // active_learners, avg_completion, skills_assessed, ai_tasks_done, avg_time_course, overdue_items
  ]
}
```
`format` ∈ `integer | percent | hours | thousands`. `delta.sentiment` ∈ `good | bad | neutral`
(encodes good-vs-bad, so "overdue up" is `bad`). Special displays: `New` (no prior baseline),
`—` (both zero).

### `GET /dashboard/activity`
Learning activity per ISO week. `{ "data": [{ "week": "2026-05-25", "sessions": 12, "completions": 5, "assessments": 3 }] }`

### `GET /dashboard/skills`
Average assessment score (coverage %) per skill.
`{ "data": [{ "skill": "Leadership", "coverage": 77 }] }`

### `GET /dashboard/completion`
Human course completions vs AI tasks completed, per week.
`{ "data": [{ "week": "2026-05-25", "human": 4, "ai": 31 }] }`

### `GET /dashboard/trending`
Top courses by enrolment volume within the team.
`{ "data": [{ "title": "Cloud Architecture", "enrollments": 14 }] }`

### `GET /dashboard/fleet`
Unified workforce — humans and AI agents for the team. Not period-scoped.
```json
{ "data": [
  { "id": "user-1", "type": "human", "name": "Manager User", "role": "L&D Manager",
    "status": "online", "tasks_completed": null },
  { "id": "agent-1", "type": "ai", "name": "AI Agent 1", "role": "Code Review Bot",
    "status": "online", "tasks_completed": 54 }
] }
```

### `GET /dashboard/insights`
Rule-based insights computed from the team's current data. Each insight has a severity,
a primary action, and a "dig deeper" detail table.
```json
{ "data": [
  {
    "id": "overdue-items", "category": "Compliance gap", "severity": "high",
    "title": "22 learning items are overdue",
    "message": "22 assigned items are past their due date and still incomplete.",
    "action": "Review overdue assignments",
    "detail": {
      "columns": ["Member", "Course", "Due date"],
      "rows": [["Hazel Hamill", "Et ipsa eos.", "2026-04-09"]]
    }
  }
] }
```
Possible ids: `overdue-items`, `skill-gaps`, `inactive-learners`, `completion-trend`
(only emitted when their threshold is crossed). `severity` ∈ `high | medium | low`.

---

## Preferences

### `GET /preferences`
The user's saved widget chart-type preferences, keyed by widget.
`{ "data": { "learning_activity": "line" } }`

### `PUT /preferences/{widget}`
Persists a widget's chart type. Body: `{ "view_type": "bar" }`
(`view_type` ∈ `bar | line | pie | donut | table`). Widget keys:
`learning_activity`, `skill_coverage`, `completion_rate`, `trending_content`.
Response: `{ "data": { "widget": "learning_activity", "view_type": "bar" } }`

---

## Assistant

### `POST /assistant/chat`
Natural-language analytics assistant backed by a real LLM (OpenAI-compatible).
```json
{ "message": "Who has skill gaps?",
  "history": [{ "role": "user", "content": "..." }],
  "context": { "kpis": { } } }
```
**Validation:** `message` ≤ 4000 chars; `history` ≤ 20 turns with roles restricted
to `user | assistant` (a client-supplied `system` role is rejected — the system
prompt is server-side); `history.*.content` ≤ 4000 chars; `context` capped at
16000 bytes of serialized JSON by default (configurable via
`LLM_CONTEXT_MAX_BYTES`). Violations return `422`.

**Response `200`** — `{ "reply": "...", "model": "gpt-4o-mini", "provider": "openai-compatible" }`
**`502`** — provider unavailable or `LLM_API_KEY` not configured.
