# Laravel API — PHP 8.5
FROM php:8.5-cli

# System deps + PostgreSQL PDO driver
RUN apt-get update \
    && apt-get install -y --no-install-recommends libpq-dev unzip git \
    && docker-php-ext-install pdo pdo_pgsql \
    && rm -rf /var/lib/apt/lists/*

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /app

# Install PHP dependencies first for better layer caching.
COPY composer.json composer.lock ./
RUN composer install --no-interaction --no-progress --prefer-dist --no-scripts

# App source (vendor/.env are excluded via .dockerignore)
COPY . .
RUN composer dump-autoload --optimize --no-scripts

EXPOSE 8000

ENTRYPOINT ["sh", "docker/entrypoint.sh"]
