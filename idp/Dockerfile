# syntax=docker/dockerfile:1

# Versions
FROM php:8.1-fpm-alpine AS php_upstream
FROM composer:latest AS composer_upstream

FROM php_upstream AS base

# Use the default production configuration
RUN cp "$PHP_INI_DIR/php.ini-development" "$PHP_INI_DIR/php.ini"

# Install necessary packages
RUN apk add --no-cache \
    git \
    openssh \
    alpine-conf

# Install PHP extensions
RUN set -eux; \
    install-php-extensions \
    opcache \
    mysqli \
    pdo_mysql \
    xdebug

# Custom xdebug configuration
COPY ./php-custom-xdebug-config.ini "$PHP_INI_DIR/conf.d/custom-xdebug-config.ini"

# Install Composer
COPY --from=composer_upstream --link /usr/bin/composer /usr/local/bin/composer

# Setup a non-root user
RUN setup-user -a appuser && \
    echo 'permit nopass :wheel' > /etc/doas.d/doas.conf

USER appuser

WORKDIR /srv

EXPOSE 9000
