# syntax=docker/dockerfile:1

# Versions
FROM php:8.0-fpm-alpine AS php_upstream
FROM composer:latest AS composer_upstream

FROM php_upstream AS base

# Use the default production configuration
RUN cp "$PHP_INI_DIR/php.ini-development" "$PHP_INI_DIR/php.ini"

# php extensions installer: https://github.com/mlocati/docker-php-extension-installer
COPY --from=ghcr.io/mlocati/php-extension-installer /usr/bin/install-php-extensions /usr/local/bin/

RUN apk add --no-cache \
    ca-certificates \
    git \
    openssh \
    make \
    alpine-conf \
    nodejs \
    npm

# -e -> Exit on Error
# -u -> Treat Unset Variables as Errors
# -x -> Print Commands
RUN set -eux; \
    install-php-extensions \
    mysqli \
    pdo_mysql \
    intl \
    zip \
    redis \
    ldap \
    xdebug \
    gd

COPY ./php-custom-xdebug-config.ini "$PHP_INI_DIR/conf.d/custom-xdebug-config.ini"

COPY --from=composer_upstream --link /usr/bin/composer /usr/local/bin/composer

RUN setup-user -a appuser && \
    echo 'permit nopass :wheel' > /etc/doas.d/doas.conf

USER appuser

WORKDIR /srv

EXPOSE 9000
