# syntax=docker/dockerfile:1

# Versions
FROM php:8.0-fpm-alpine AS php_upstream
FROM mlocati/php-extension-installer:latest AS php_extension_installer_upstream
FROM composer:latest AS composer_upstream
FROM nginx:1.25-alpine

# The different stages of this Dockerfile are meant to be built into separate images
# https://docs.docker.com/develop/develop-images/multistage-build/#stop-at-a-specific-build-stage
# https://docs.docker.com/compose/compose-file/#target

# Base PHP Image
FROM php_upstream AS php_base

# acl     -> offers more advanced permission handling, and provide commands such as `getfacl` and `setfacl `
# fcgi    -> Fast Common Gateway Interface, which does improving performance
# file    -> To analyze any file
# gettext -> For localization
# git     -> Provide git commands
RUN apk add --no-cache \
		acl \
		fcgi \
		file \
		gettext \
		git

# php extensions installer: https://github.com/mlocati/docker-php-extension-installer
COPY --from=php_extension_installer_upstream --link /usr/bin/install-php-extensions /usr/local/bin

# -e -> Exit on Error
# -u -> Treat Unset Variables as Errors
# -x -> Print Commands
RUN set -eux; \
    install-php-extensions \
        a