#!/bin/bash
set -e

echo "Fixing permissions..."

chown -R www-data:www-data storage bootstrap/cache || true
chown -R 775 storage bootstrap/cache || true
chown 1777 /temp || true

echo "Running migrations..."

php artisan migrate --force || true

echo "Starting PHP-FPM..."

exec "$@"