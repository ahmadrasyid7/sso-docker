FROM php:8.0-fpm-alpine

ENV HOME /www-data
USER root

RUN apk update
RUN apk add --no-cache \
    $PHPIZE_DEPS \
    openssl-dev 

RUN apk add git libzip-dev zip grep libpng-dev nodejs yarn

# === ADD SSH (tanpa ubah apapun yang lain) ===
RUN apk add --no-cache openssh
# ===========================================

RUN docker-php-source extract \
    && docker-php-ext-install pdo_mysql gd zip\
    && docker-php-source delete
RUN pecl channel-update pecl.php.net

RUN pecl install redis\
    && pecl install \
    && docker-php-ext-enable redis \
    && docker-php-ext-install mysqli && docker-php-ext-enable mysqli

COPY config/php-redis.ini  /usr/local/etc/php/php.ini

RUN pecl install mongodb-1.17.0 \
    && docker-php-ext-enable mongodb

RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer
RUN composer self-update 2.2.9

RUN docker-php-ext-install calendar

RUN chown -R www-data /www-data/.composer
USER www-data
WORKDIR /var/www
EXPOSE 9000
 