FROM php:8.3-fpm-alpine

WORKDIR /var/www

# Dependencies
RUN set -ex \
    && apk update \
    && apk add --no-cache \
        bash \
        bash-completion \
        coreutils \
        freetype \
        icu-libs \
        libcurl \
        libjpeg-turbo-dev \
        libpng \
        libxml2 \
        libzip-dev \
        mariadb-client \
        mariadb-connector-c \
        nano \
        oniguruma \
        unzip \
        util-linux \
        wget \
        zip \
        zlib

# Install PHP extensions
RUN set -ex \
    && apk add --no-cache --virtual .build-deps \
        autoconf \
        curl-dev \
        file \
        freetype-dev \
        gcc \
        icu-dev \
        libc-dev \
        libpng-dev \
        libxml2-dev \
        make \
        mariadb-connector-c-dev \
        oniguruma-dev \
        zlib-dev \
    && docker-php-ext-configure gd \
       --with-freetype=/usr/include/ \
       --with-jpeg=/usr/include/ \
    && docker-php-ext-install \
        curl \
        exif \
        gd \
        intl \
        mbstring \
        mysqli \
        opcache \
        pdo \
        pdo_mysql \
        zip \
    && apk del --no-network .build-deps

# Install WP-CLI
RUN curl -sS -o /usr/local/bin/wp https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
    && chmod +x /usr/local/bin/wp
