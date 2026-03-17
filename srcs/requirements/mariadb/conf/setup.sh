#!/bin/sh

service mariadb start;

echo "CREATE DATABASE IF NOT EXISTS \`${SQL_DATABASE}\`;" >> db1.sql
echo "CREATE USER IF NOT EXISTS \`${SQL_USER}\`@'localhost' IDENTIFIED BY '${SQL_PASSWORD}';" >> db1.sql
echo "GRANT ALL PRIVILEGES ON \`${SQL_DATABASE}\`.* TO \`${SQL_USER}\`@'%' IDENTIFIED BY '${SQL_PASSWORD}';" >> db1.sql
echo "ALTER USER 'root'@'localhost' IDENTIFIED BY '${SQL_ROOT_PASSWORD}';" >> db1.sql
echo "FLUSH PRIVILEGES;" >> db1.sql
echo "exit" >> db1.sql

mariadb < db1.sql

kill $(cat /var/run/mysqld/mysqld.pid)

mariadb
