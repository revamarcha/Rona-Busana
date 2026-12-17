#!/bin/sh
set -eu

mkdir -p /tmp/caddy/config /tmp/caddy/data

runtime_db_url="${DB_URL:-${DATABASE_URL:-}}"
migration_db_url="${DATABASE_URL_UNPOOLED:-${runtime_db_url}}"

if [ -n "${migration_db_url:-}" ] || { [ -n "${DB_HOST:-}" ] && [ "${DB_HOST}" != "127.0.0.1" ]; }; then
    if [ "${RUN_MIGRATIONS:-true}" = "true" ]; then
        DB_URL="${migration_db_url}" php artisan migrate --force
        DB_URL="${migration_db_url}" php artisan db:seed --class=RoleSeeder --force
    fi
fi

if [ -n "${runtime_db_url:-}" ]; then
    export DB_URL="${runtime_db_url}"
fi

exec frankenphp run --config /etc/frankenphp/Caddyfile
