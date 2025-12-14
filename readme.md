# Laravel Docker Setup

![Docker](https://img.shields.io/badge/Docker-2496ED?logo=docker&logoColor=white)
![PHP](https://img.shields.io/badge/PHP-8.4-777BB4?logo=php)
![Laravel](https://img.shields.io/badge/Laravel-12.x-FF2D20?logo=laravel)

Production-ready Docker configuration for Laravel applications with multi-environment support (development, production, test, business-test).

## Project Structure
```bash
├── docker/
│   ├── php/           # PHP-FPM configuration
│   │   ├── Dockerfile
│   │   ├── entrypoint.sh
│   │   └── php.ini
│   ├── nginx/         # Nginx configuration
│   │   ├── Dockerfile
│   │   └── templates/ # Environment-specific configs
│   └── postgres/      # PostgreSQL init scripts
├── src/               # Laravel application code
├── secrets/           # Production secrets (gitignored)
├── docker-compose.yml
├── docker-compose.prod.yml
└── .env.example
```

## Quick Start
```bash
# Clone repository
git clone your-repo-url src

# Copy example environment file
cp .env.example .env

# Generate application key
php src/artisan key:generate --ansi
```

## Production Deployment
```bash
# Create secrets directory
mkdir -p secrets
echo "my_secure_db_password" > secrets/db_password.txt
openssl req -x509 -newkey rsa:4096 -nodes -keyout secrets/ssl_key.pem -out secrets/ssl_cert.pem -days 365

# Start production services
docker compose -f docker-compose.yml -f docker-compose.prod.yml up -d --build --no-cache
```

## Test Environments
```bash
# Create secrets directory
# Unit/Feature tests (optimized)
docker compose build --target test php
docker compose run --rm php php artisan test

# Business acceptance tests (with coverage)
docker compose build --target business-test php
docker compose run --rm php php -dxdebug.mode=coverage artisan test --coverage-html /var/www/html/coverage
```

## Additional:
```dotenv
# Disabling external ports
NGINX_EXT_PORT=80
NGINX_SSL_EXT_PORT=443
POSTGRES_EXT_PORT= # (leave empty to disable external access)
REDIS_EXT_PORT=    # (leave empty to disable external access)
```
