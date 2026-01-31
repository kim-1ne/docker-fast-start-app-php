FROM php:8.2-fpm-alpine

# Устанавливаем зависимости
RUN apk add --no-cache curl git unzip \
    && curl -sS https://getcomposer.org/installer | php -- \
        --install-dir=/usr/local/bin --filename=composer

WORKDIR /app

CMD ["php-fpm"]