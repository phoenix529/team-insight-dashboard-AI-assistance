# Team Insights Dashboard — API

The Laravel 13 backend for the Team Insights Dashboard. It serves all dashboard data
(KPIs, insights, widgets, workforce fleet, preferences, and the LLM assistant) from
PostgreSQL as a team-scoped, Sanctum-authenticated JSON API under `/api/v1`.

## Prerequisites

PHP 8.5, Composer 2.x, and PostgreSQL 15+ — see the [root README](../README.md) for
versions, database creation, and `.env` configuration.

## Run

```bash
cp .env.example .env          # then set DB_* and (optionally) LLM_API_KEY
composer install
php artisan key:generate
php artisan migrate --seed    # builds schema + seeds ~6 months of data
php artisan serve             # http://127.0.0.1:8000
```

## Test

The feature tests run against a dedicated Postgres test database:

```bash
createdb insights_dashboard_test   # once
php artisan test
```

## More

- [Root README](../README.md) — full setup (Docker and local), demo credentials, testing strategy.
- [API reference](../docs/api.md) — every endpoint, with request/response examples.
- [Architecture notes](../ARCHITECTURE.md) · [ERD](../docs/erd.md)
