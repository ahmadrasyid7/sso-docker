# syntax=docker/dockerfile:1

# Versions
FROM php:8.1-fpm-alpine

# Use the default production configuration
RUN cp "$PHP_INI_DIR/php.ini-development" "$PHP_INI_DIR/php.ini"

# Install dependencies
RUN set -eux; \
    apk add --no-cache \
    git \
    alpine-conf \
    # ldap runtime dependencies
    libldap

# Install PIE for installing PHP extensions
RUN set -eux; \
    curl -fsSL https://github.com/php/pie/releases/latest/download/pie.phar \
        -o /usr/local/bin/pie \
    && chmod +x /usr/local/bin/pie

# Install php extensions
RUN set -eux; \
    apk add --no-cache --virtual .build-deps \
        $PHPIZE_DEPS \
        linux-headers \
        openldap-dev \
    && docker-php-ext-configure ldap \
    && docker-php-ext-install mysqli pdo_mysql ldap \
    && pie install xdebug/xdebug \
    && pie install phpredis/phpredis \
    && apk del .build-deps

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
