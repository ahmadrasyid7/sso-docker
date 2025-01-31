# syntax=docker/dockerfile:1

FROM node:22-alpine

RUN apk update && apk add --no-cache \
        alpine-conf

RUN setup-user -a appuser && \
    echo 'permit nopass :wheel' > /etc/doas.d/doas.conf

USER appuser

WORKDIR /srv
