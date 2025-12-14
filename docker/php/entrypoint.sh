#!/bin/sh
set -e

chown -R laravel:laravel /var/www/html
find /var/www/html/storage /var/www/html/bootstrap/cache -type d -exec chmod 775 {} \;
find /var/www/html/storage /var/www/html/bootstrap/cache -type f -exec chmod 664 {} \;

if [ ! -f .env ] || [ -z "$(grep APP_KEY .env)" ]; then
    cp .env.example .env
    php artisan key:generate --force
fi

exec "$@"