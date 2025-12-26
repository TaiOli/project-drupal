FROM php:8.3-apache

# Dependências
RUN apt-get update && apt-get install -y \
    git \
    unzip \
    curl \
    libjpeg62-turbo-dev \
    libpng-dev \
    libwebp-dev \
    libfreetype6-dev \
    libzip-dev \
    libicu-dev \
    libonig-dev \
    libxml2-dev \
    default-mysql-client \
    && docker-php-ext-configure gd --with-freetype --with-jpeg --with-webp \
    && docker-php-ext-install \
        gd \
        intl \
        pdo_mysql \
        zip \
        opcache \
    && apt-get clean

# Apache
RUN a2enmod rewrite headers
COPY apache-drupal.conf /etc/apache2/sites-available/000-default.conf

# PHP config
COPY php.ini /usr/local/etc/php/conf.d/custom.ini

# Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Init script
COPY init.sh /init.sh
RUN chmod +x /init.sh

WORKDIR /var/www/html

ENTRYPOINT ["/init.sh"]