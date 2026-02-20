# syntax=docker/dockerfile:1

FROM nginx:stable-alpine

# Update apk repositories
RUN apk update

# Copy the nginx configuration file
COPY ./nginx-idp.conf /etc/nginx/conf.d/idp.conf
COPY ./nginx-acs.conf /etc/nginx/conf.d/acs.conf
COPY ./nginx-acs-google.conf /etc/nginx/conf.d/acs-google.conf
COPY ./nginx-acs-okta.conf /etc/nginx/conf.d/acs-okta.conf
COPY ./nginx-acs-duo.conf /etc/nginx/conf.d/acs-duo.conf
COPY ./nginx-rschool-api.conf /etc/nginx/conf.d/rschool-api.conf
COPY ./nginx-rschool-api2.conf /etc/nginx/conf.d/rschool-api2.conf
