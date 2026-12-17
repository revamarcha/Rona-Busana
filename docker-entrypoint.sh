#!/bin/sh
set -eu

mkdir -p /tmp/caddy/config /tmp/caddy/data

export DB_URL="${DB_URL:-${DATABASE_URL:-}}"

if [ -n "${DB_URL:-}" ] || { [ -n "${DB_HOST:-}" ] && [ "${DB_HOST}" != "127.0.0.1" ]; }; then
    if [ "${RUN_MIGRATIONS:-true}" = "true" ]; then
        php artisan migrate --force
        php artisan db:seed --class=RoleSeeder --force
    fi
fi

exec frankenphp run --config /etc/frankenphp/Caddyfile
