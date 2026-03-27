#!/bin/sh

mkdir -p /var/run/mysqld
chown mysql:mysql /var/run/mysqld

until mariadb -u root -e "SELECT 1" > /dev/null 2>&1; do
  sleep 1
done

mariadbd &
MARIADB_PID=$!

mariadb -v -u root << EOF
CREATE DATABASE IF NOT EXISTS $SQL_DATABASE;
CREATE USER IF NOT EXISTS '$SQL_USER'@'%' IDENTIFIED BY '$SQL_PASSWORD';
GRANT ALL PRIVILEGES ON $SQL_DATABASE.* TO '$SQL_USER'@'%' IDENTIFIED BY '$SQL_PASSWORD';
GRANT ALL PRIVILEGES ON $SQL_DATABASE.* TO 'root'@'%' IDENTIFIED BY '$SQL_ROOT_PASSWORD';
SET PASSWORD FOR 'root'@'localhost' = PASSWORD('$SQL_ROOT_PASSWORD');
EOF

wait $MARIADB_PID