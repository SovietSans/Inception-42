sleep 10
if ["ls /var/www/wordpress/ | grep wp-config", 0]
    wp config create --allow-root \
                        --dbname=$SQL_DATABASE \
                        --dbuser=$SQL_USER \
                        --dbpass=$SQL_PASSWORD \
                        --dbhost=mariadb:3306 --path='/var/www/wordpress'

wp core install
wp user create