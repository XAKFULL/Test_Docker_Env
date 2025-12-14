ARG PHP_VERSION=8.4
ARG COMPOSER_VERSION=2.7
ARG UID=1000
ARG GID=1000

# ----------------------------
# BUILD STAGE (Common dependencies)
# ----------------------------
FROM php:${PHP_VERSION}-fpm AS build

RUN apt-get update && apt-get install -y \
    libpq-dev \
    libzip-dev \
    unzip \
    git \
    curl \
    --no-install-recommends \
    && docker-php-ext-install pdo_pgsql pgsql zip \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

RUN pecl install -o -f redis \
    && docker-php-ext-enable redis

COPY --from=composer:${COMPOSER_VERSION} /usr/bin/composer /usr/bin/composer

COPY ./docker/php/php.ini /usr/local/etc/php/conf.d/custom.ini

RUN groupadd -g ${GID} laravel && \
    useradd -u ${UID} -g laravel -m -s /bin/bash laravel \
    && chown -R laravel:laravel /var/www/html

USER laravel

WORKDIR /var/www/html

# ----------------------------
# DEVELOPMENT STAGE
# ----------------------------
FROM build AS development

USER root

RUN pecl install xdebug \
    && docker-php-ext-enable xdebug \

USER laravel

COPY --chown=laravel:laravel ./docker/php/entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["entrypoint.sh"]
CMD ["php-fpm"]

# ----------------------------
# PRODUCTION STAGE
# ----------------------------
FROM build AS production

COPY --chown=laravel:laravel ./docker/php/entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["entrypoint.sh"]
CMD ["php-fpm"]

# ----------------------------
# TEST STAGE
# ----------------------------
FROM build AS test

COPY --chown=laravel:laravel ./docker/php/entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["entrypoint.sh"]
CMD ["php-fpm"]

# ----------------------------
# BUSINESS-TEST STAGE
# ----------------------------
FROM build AS business-test

USER laravel

COPY --chown=laravel:laravel ./docker/php/entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["entrypoint.sh"]
CMD ["php-fpm"]