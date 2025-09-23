#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

# Make sure docker is in PATH for cron
export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

# Load secrets
if [ -f .env.backup ]; then
  set -a; . ./.env.backup; set +a
fi
: "${SUPA_REF:?SUPA_REF not set}"; : "${SUPA_DB_PW:?SUPA_DB_PW not set}"

mkdir -p backups

# Use Postgres 17 client and host networking (so IPv6 works)
# If your docker is not at /usr/bin/docker, it’s fine—PATH above should find it.
docker run --rm --network host -i \
  -e SUPA_REF -e SUPA_DB_PW \
  -v "$PWD:/ws" -w /ws postgres:17-alpine sh -eu <<'SH'
export PGHOST="db.${SUPA_REF}.supabase.co"
export PGUSER="postgres"
export PGPASSWORD="${SUPA_DB_PW}"
export PGDATABASE="postgres"
export PGSSLMODE="require"

TS=$(date +%F_%H%M%S)

# 1) Schema only (DDL)
pg_dump --schema-only --no-owner --no-privileges > "backups/schema_${TS}.sql"

# 2) Roles & globals (helpful for local/staging restores)
pg_dumpall -g > "backups/globals_${TS}.sql"

# 3) (Optional) Full data snapshot — comment this block out if you don’t want data backups
pg_dump -Fc --no-owner --no-privileges > "backups/full_${TS}.dump"

# quick report
echo "Created:"
ls -lh backups | tail -n +1 | sed -n '1,10p'
SH

# Retention: keep 14 days of full dumps, 30 days of schema/globals
find backups -name 'full_*.dump'   -mtime +14 -type f -delete || true
find backups -name 'schema_*.sql'  -mtime +30 -type f -delete || true
find backups -name 'globals_*.sql' -mtime +30 -type f -delete || true
