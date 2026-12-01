FROM php:8.4-apache
RUN apt-get update && apt-get install -y --no-install-recommends mariadb-server mariadb-client libavif-dev libjpeg62-turbo-dev libpng-dev libwebp-dev && docker-php-ext-configure gd --with-jpeg --with-webp --with-avif && docker-php-ext-install -j2 gd pdo_mysql && rm -rf /var/lib/apt/lists/*
COPY backend/ /var/www/html/
COPY backend/docker-start.sh /usr/local/bin/demo-start
RUN chmod +x /usr/local/bin/demo-start && printf '%s\n' '<Directory /var/www/html/config>' 'Require all denied' '</Directory>' '<Directory /var/www/html/uploads>' 'AllowOverride None' '<FilesMatch "\\.(php|phtml|phar)$">' 'Require all denied' '</FilesMatch>' '</Directory>' > /etc/apache2/conf-enabled/demo-security.conf && chown -R www-data:www-data /var/www/html/uploads
EXPOSE 80
CMD ["/usr/local/bin/demo-start"]
