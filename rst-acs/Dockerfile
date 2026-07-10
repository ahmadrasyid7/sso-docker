# syntax=docker/dockerfile:1

# Versions
FROM php:8.0-fpm-alpine

# Use the default development configuration
RUN cp "$PHP_INI_DIR/php.ini-development" "$PHP_INI_DIR/php.ini"

# Install dependencies
RUN set -eux; \
    apk add --no-cache \
    git \
    ca-certificates \
    openssl \
    alpine-conf

# Install php extensions
RUN set -eux; \
    apk add --no-cache --virtual .build-deps \
        $PHPIZE_DEPS \
        linux-headers \
    && docker-php-ext-install -j$(nproc) mysqli pdo_mysql \
    && pecl channel-update pecl.php.net \
    && pecl install xdebug \
    && pecl install redis \
    && docker-php-ext-enable xdebug redis \
    && apk del .build-deps

# Custom xdebug configuration
COPY ./php-custom-xdebug-config.ini "$PHP_INI_DIR/conf.d/custom-xdebug-config.ini"

# Install Composer
COPY --from=composer:latest --link /usr/bin/composer /usr/local/bin/composer

# Setup a non-root user
RUN setup-user -a appuser && \
    echo 'permit nopass :wheel' > /etc/doas.d/doas.conf

USER appuser

WORKDIR /srv/rst-acs

EXPOSE 9000
