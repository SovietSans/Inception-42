#!/bin/bash

sec=0
until mysql -h mariadb -u root -p${SQL_ROOT_PASSWORD} -e "SELECT 1" > /dev/null 2>&1; do
    echo "INFO: waiting mariadb... : $((sec++)).0s"
    sleep 1
done

set -e

if [ ! -f '/var/www/html/wp-config.php' ]; then
    cd /var/www/html
    wp core download --allow-root

    if [ -d 'wordpress' ]; then
        mv wordpress/* .
        rmdir wordpress
    fi

    wp config create --allow-root \
                   --dbname=${SQL_DATABASE} \
                   --dbuser=${SQL_USER} \
                   --dbpass=${SQL_PASSWORD} \
                   --dbhost=mariadb:${MARIADB_PORT} --path='/var/www/html'
    wp core install --allow-root --url=${DOMAIN_NAME} \
                  --title=${WP_TITLE} \
                  --admin_user=${WP_ADMIN_USER} \
                  --admin_password=${WP_ADMIN_PASSWORD} \
                  --admin_email=${WP_ADMIN_EMAIL} \
                  --path='/var/www/html' || true
    wp user create "${WP_USER}" "${WP_EMAIL}" --user_pass="${SQL_PASSWORD}" \
                                             --role=author \
                                             --allow-root
    wp option update users_can_register 1 --allow-root --path='/var/www/html'
fi


exec php-fpm8.2 -F
