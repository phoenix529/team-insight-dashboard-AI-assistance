#!/usr/bin/env bash
#
# One-command local setup for the Team Insights Dashboard.
# Run from the repository root:  ./scripts/setup.sh

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "==> Backend: dependencies"
cd "$ROOT/backend"
composer install --no-interaction

if [ ! -f .env ]; then
  echo "==> Backend: creating .env from .env.example"
  cp .env.example .env
fi

echo "==> Backend: app key"
php artisan key:generate --force

echo "==> Backend: migrate + seed (this rebuilds the schema and seeds ~6 months of data)"
php artisan migrate:fresh --seed --force

echo "==> Frontend: dependencies"
cd "$ROOT/frontend"
npm install

cat <<'EOF'

✅ Setup complete.

Start the two dev servers in separate terminals:

  cd backend  && php artisan serve     # http://127.0.0.1:8000
  cd frontend && npm run dev           # http://localhost:5173

Then sign in at http://localhost:5173 with:
  manager@example.com / password
EOF
