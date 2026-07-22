FROM php:8.4-fpm

## install system dependencies and php extensions
RUN apt-get update && apt-get install -y \
    unzip git curl libzip-dev zip default-mysql-client \
    && docker-php-ext-install pdo pdo_mysql zip bcmath

## install composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

WORKDIR /var/www

#copy application files
COPY . /var/www

#install composer dependencies
RUN cd core && composer install --no-interaction --prefer-dist --optimize-autoloader --no-scripts

#copy entrypoint
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

ENTRYPOINT ["docker-entrypoint.sh"]

CMD ["php-fpm", "-F"]