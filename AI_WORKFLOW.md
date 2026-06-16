# AI Workflow

## Tools used

- **Claude Code (Anthropic)** — primary assistant for analysis, implementation, and
  verification across both backend and frontend.
- Standard local toolchain (PHP/Composer, Node/Vite, `psql`/`pg_dump`) driven through the
  assistant for running migrations, seeding, and end-to-end checks.

## How I worked

I started by going through the brief against the existing repo and writing down the gaps,
then prioritised them — auth, team scoping, the KPI engine and insights were the real
blockers. From there I built back to front: models and relationships, Sanctum auth, the
team-scoped KPI/insight services, then the React app (login, KPI cards, widgets, the
preference persistence), and finally the docs.

I leaned on the AI for the boilerplate-heavy and repetitive parts, but verified everything by
actually running it — hitting the API with tokens via `curl` and clicking through the UI in a
browser — rather than trusting that it compiled. That's how I caught things like the fleet
endpoint needing team scoping and the duplicate dashboard requests.

## Decisions I made myself

- The period-comparison rules (full prior calendar period vs an equal-length preceding window)
  where the brief was ambiguous.
- Modelling humans and AI agents as two tables instead of one polymorphic `kind` column.
- Using enrolment volume as the "trending content" proxy since there's no view data.
- Making the KPI direction encode good-vs-bad (overdue going up is red), not the raw sign.

## What I'd do differently

- Add admin and user portals for creating users.
- Set up a CI/CD pipeline for deployments.

