# syntax=docker/dockerfile:1

# Versions
FROM php:8.3-fpm-alpine

# Use the default development configuration
RUN cp "$PHP_INI_DIR/php.ini-development" "$PHP_INI_DIR/php.ini"

# Install dependencies
RUN set -eux; \
    apk add --no-cache \
    git \
    alpine-conf \
    ca-certificates \
    openssl \
    tzdata \
    # gd runtime dependencies
    freetype \
    libpng \
    libjpeg-turbo \
    libwebp \
    # zip runtime dependencies
    libzip \
    # gmp runtime dependencies
    gmp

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
        # Install dependencies for gd extension
        freetype-dev \
        libpng-dev \
        libjpeg-turbo-dev \
        libwebp-dev \
        # Install dependencies for zip extension
        libzip-dev \
        # Install dependencies for gmp extension
        gmp-dev \
        # Install dependencies for soap extension
        libxml2-dev \
        # Install dependencies for mongodb extension (TLS support)
        openssl-dev \
    && docker-php-ext-configure gd \
        --with-freetype \
        --with-jpeg \
        --with-webp \
    && docker-php-ext-install -j$(nproc) pdo_mysql gd gmp zip bcmath soap \
    # composer.lock pins mongodb/mongodb 2.5.x, which requires ext-mongodb ^2.5
    && pie install mongodb/mongodb-extension:^2.5 \
    && pie install xdebug/xdebug \
    && apk del .build-deps

# Custom php and xdebug configuration
COPY ./php-custom-config.ini "$PHP_INI_DIR/conf.d/zz-custom-config.ini"
COPY ./php-custom-xdebug-config.ini "$PHP_INI_DIR/conf.d/custom-xdebug-config.ini"

# Payment/ISRS integrations set CURLOPT_CAINFO to /etc/ssl/certs/cacert.pem
RUN ln -sf /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/cacert.pem

# Install Composer
COPY --from=composer:latest --link /usr/bin/composer /usr/local/bin/composer

# Setup a non-root user
RUN setup-user -a appuser && \
    echo 'permit nopass :wheel' > /etc/doas.d/doas.conf

# Smarty cache used when a tenant config enables smarty.use_new_cache
RUN mkdir -p /var/cache/smarty/cache /var/cache/smarty/compile && \
    chown -R appuser:appuser /var/cache/smarty

USER appuser

WORKDIR /srv/rsp-crmnscu

EXPOSE 9000
