# Use the official PHP image with FPM
FROM php:8.2-fpm

# Install system dependencies (needed for PostgreSQL and Laravel)
RUN apt-get update && apt-get install -y \
    git \
    curl \
    libpng-dev \
    libonig-dev \
    libxml2-dev \
    zip \
    unzip \
    libpq-dev

# Install PHP extensions for PostgreSQL
RUN docker-php-ext-install pdo pdo_pgsql mbstring exif pcntl bcmath gd

# Get the latest Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Set working directory inside the container
WORKDIR /var/www

# Copy all project files to the container
COPY . .

# Install Laravel dependencies
RUN composer install --no-dev --no-interaction --prefer-dist

# Fix permissions for Laravel folders
RUN chown -R www-data:www-data /var/www/storage /var/www/bootstrap/cache

# Start the Laravel server on the port Render provides
CMD php artisan serve --host=0.0.0.0 --port=$PORT