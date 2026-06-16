#!/bin/sh
# Container entrypoint for the Laravel API.
# The db service is already healthy (compose depends_on), so we can migrate immediately.
set -e

[ -f .env ] || cp .env.example .env

# `php artisan serve` only forwards env vars that exist in the .env FILE to its
# per-request worker processes — values set purely in the container environment
# (compose `environment:`) are NOT seen by requests. So we materialise the runtime
# config into .env: strip the keys we own, then append authoritative values.
sed -i \
  -e '/^APP_ENV=/d' -e '/^APP_DEBUG=/d' -e '/^APP_URL=/d' \
  -e '/^DB_CONNECTION=/d' -e '/^DB_HOST=/d' -e '/^DB_PORT=/d' \
  -e '/^DB_DATABASE=/d' -e '/^DB_USERNAME=/d' -e '/^DB_PASSWORD=/d' \
  -e '/^LLM_API_KEY=/d' \
  .env

{
  echo "APP_ENV=${APP_ENV:-local}"
  echo "APP_DEBUG=${APP_DEBUG:-true}"
  echo "APP_URL=${APP_URL:-http://localhost:8000}"
  echo "DB_CONNECTION=${DB_CONNECTION:-pgsql}"
  echo "DB_HOST=${DB_HOST:-db}"
  echo "DB_PORT=${DB_PORT:-5432}"
  echo "DB_DATABASE=${DB_DATABASE:-insights_dashboard}"
  echo "DB_USERNAME=${DB_USERNAME:-insights_user}"
  echo "DB_PASSWORD=${DB_PASSWORD:-admin123}"
  echo "LLM_API_KEY=${LLM_API_KEY:-}"
} >> .env

# Generate an app key if one isn't set.
php artisan key:generate --force

# Rebuild the schema and seed ~6 months of demo data on every boot for a clean demo state.
php artisan migrate:fresh --seed --force

# Serve the API on all interfaces so the frontend container can reach it.
exec php artisan serve --host 0.0.0.0 --port 8000
