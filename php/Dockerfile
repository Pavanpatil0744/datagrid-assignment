FROM php:7.3-fpm

# Install required PHP extensions
RUN docker-php-ext-install mysqli pdo pdo_mysql

WORKDIR /var/www/html

# Copy application files
COPY . .

EXPOSE 9000
