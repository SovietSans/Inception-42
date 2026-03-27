#!/bin/sh

until mysql -h mariadb -u root -p${SQL_ROOT_PASSWORD} -e "SELECT 1" > /dev/null 2>&1; do
  sleep 1
done

set -e

cd /var/www/html
wp core download --allow-root
wp config create --allow-root \
                 --dbname=${SQL_DATABASE} \
                 --dbuser=${SQL_USER} \
                 --dbpass=${SQL_PASSWORD} \
                 --dbhost=mariadb:3306 --path='/var/www/html'
wp core install --allow-root --url=${DOMAIN_NAME} \
                --title=${WP_TITLE} \
                --admin_user=${WP_ADMIN_USER} \
                --admin_password=${WP_ADMIN_PASSWORD} \
                --admin_email=${WP_ADMIN_EMAIL}
wp user create "${SQL_USER}" "${WP_EMAIL}" --user_pass="${SQL_PASSWORD}" --role=author

exec php-fpm7.3 -F

