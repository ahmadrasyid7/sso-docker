# syntax=docker/dockerfile:1

# Versions
FROM php:8.1-fpm-alpine

# Use the default production configuration
RUN cp "$PHP_INI_DIR/php.ini-development" "$PHP_INI_DIR/php.ini"

# Install dependencies
RUN set -eux; \
    apk add --no-cache \
    git \
    alpine-conf

# Install PIE for installing PHP extensions
RUN set -eux; \
    curl -fsSL https://github.com/php/pie/releases/latest/download/pie.phar \
        -o /usr/local/bin/pie \
    && chmod +x /usr/local/bin/pie

# Install xdebug php extension
RUN set -eux; \
    apk add --no-cache --virtual .build-deps \
        $PHPIZE_DEPS \
        linux-headers \
    && pie install xdebug/xdebug \
    && apk del .build-deps

# Install mysqli and pdo_mysql php extensions
RUN set -eux; \
    docker-php-ext-install mysqli pdo_mysql

# Custom xdebug configuration
COPY ./php-custom-xdebug-config.ini "$PHP_INI_DIR/conf.d/custom-xdebug-config.ini"

# Install Composer
COPY --from=composer:latest --link /usr/bin/composer /usr/local/bin/composer

# Setup a non-root user
RUN setup-user -a appuser && \
    echo 'permit nopass :wheel' > /etc/doas.d/doas.conf

USER appuser

WORKDIR /srv/idp

EXPOSE 9000
