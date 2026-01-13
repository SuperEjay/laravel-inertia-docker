FROM php:8.2-fpm
ARG uid=1000
ARG user=superejay

# System dependencies
RUN apt-get update && apt-get install -y \
    git \
    curl \
    libpng-dev \
    libonig-dev \
    libxml2-dev \
    libzip-dev \
    zip \
    unzip

RUN apt-get clean && rm -rf /var/lib/apt/lists/*

# PHP extensions
RUN docker-php-ext-install pdo pdo_mysql mbstring exif pcntl bcmath gd

# Configure PHP-FPM to listen on all interfaces (required for Docker networking)
RUN sed -i 's/listen = 127.0.0.1:9000/listen = 0.0.0.0:9000/' /usr/local/etc/php-fpm.d/www.conf

#Install Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

RUN useradd -u ${uid} -ms /bin/bash -g www-data ${user}

WORKDIR /var/www

COPY --chown=${user}:www-data . .

USER ${user}

EXPOSE 9000

CMD ["php-fpm"]