FROM php:8.2-apache

# Active mod_rewrite
RUN a2enmod rewrite

# Copie le code dans Apache
COPY ./src /var/www/html/

# Permissions
RUN chown -R www-data:www-data /var/www/html