#!/bin/bash
set -e

mkdir -p core/storage/framework/{sessions,views,cache/data}
mkdir -p core/storage/logs
mkdir -p core/bootstrap/cache
chown -R www-data:www-data core/storage core/bootstrap/cache || true
chmod -R 775 core/storage core/bootstrap/cache || true

echo "Fixing permissions..."

chown -R www-data:www-data core/storage bootstrap/cache || true
chown -R 775 core/storage core/bootstrap/cache || true
chown 1777 /temp || true



echo "Starting PHP-FPM..."

exec "$@"