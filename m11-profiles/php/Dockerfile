# syntax=docker/dockerfile:1
FROM php:8.6-apache
# Drop the default port 80 site and use our 8080 site instead.
RUN sed -i 's/^Listen 80$//' /etc/apache2/ports.conf \
 && a2dissite 000-default
COPY apache-sniplink.conf /etc/apache2/sites-available/sniplink.conf
RUN a2ensite sniplink
COPY src/ /var/www/html/src/
COPY public/ /var/www/html/public/
USER www-data
EXPOSE 8080
