FROM php:8.2-cli

# تثبيت المكتبات المطلوبة
RUN apt-get update && apt-get install -y \
    zip unzip git libzip-dev libonig-dev libpng-dev \
    && docker-php-ext-install pdo pdo_mysql mbstring zip exif pcntl

# إضافة Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html

# نسخ ملفات المشروع
COPY . .

# تثبيت Composer dependencies بدون scripts لتجنب مشاكل الـ Docker
RUN composer install --prefer-dist --no-dev --optimize-autoloader --no-scripts --no-interaction

EXPOSE 8000

CMD ["php", "artisan", "serve", "--host=0.0.0.0", "--port=8000"]
