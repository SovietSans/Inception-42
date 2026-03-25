#!/bin/sh

sleep 10

set -e

cd /var/www
wp core download --allow-root
wp config create --allow-root \
                 --dbname=${SQL_DATABASE} \
                 --dbuser=${SQL_USER} \
                 --dbpass=${SQL_ROOT_PASSWORD} \
                 --dbhost=mariadb:3306 --path='/var/www/wordpress'
wp core install --allow-root --url=${DOMAIN_NAME} \
                --title=${WP_TITLE} \
                --admin_user=${WP_ADMIN_USER} \
                --admin_password=${WP_ADMIN_PASSWORD} \
                --admin_email=${WP_ADMIN_EMAIL}
wp user create "${SQL_USER}" "${WP_EMAIL}" --user_pass="${SQL_PASSWORD}" --role=author
cd /var/www/wordpress

exec php-fpm7 -F

