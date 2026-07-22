#!/bin/bash
set -e

echo "Fixing permissions..."

mkdir -p storage/framework/sessions
mkdir -p storage/framework/views
mkdir -p storage/framework/cache/data
mkdir -p storage/logs
mkdir -p bootstrap/cache

chown -R www-data:www-data storage bootstrap/cache || true

chmod -R 775 storage bootstrap/cache || true

echo "Running migrations..."

php artisan migrate --force || true

echo "Starting PHP-FPM..."

exec "$@"
