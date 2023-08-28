FROM php:8.0-fpm-alpine

ARG user
ARG uid

ADD https://github.com/mlocati/docker-php-extension-installer/releases/latest/download/install-php-extensions /usr/local/bin/

RUN chmod +x /usr/local/bin/install-php-extensions 

RUN install-php-extensions pdo_mysql mysqli

COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

RUN adduser -S ${user} -u ${uid} -h /home/${user}

RUN addgroup -S ${user}

RUN addgroup ${user} ${user}

RUN addgroup ${user} root

RUN addgroup ${user} www-data

RUN mkdir -p /home/$user/.composer && \
    chown -R ${user}:${user} /home/${user} 

WORKDIR /var/www/httpdocs

# CMD composer dump-autoload && composer install

USER ${user}
