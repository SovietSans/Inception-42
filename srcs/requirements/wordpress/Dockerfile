FROM debian:bookworm
ARG WP_PORT
ARG MARIADB_PORT

RUN apt-get update -y && apt upgrade -y
RUN apt-get install wget -y
RUN apt-get install curl -y
RUN apt-get install -y php8.2 \
                       php-fpm \
                       php-mysql \
                       mariadb-client
RUN apt-get install sendmail -y

RUN wget https://fr.wordpress.org/wordpress-6.0-fr_FR.tar.gz -P /var/www
RUN cd /var/www && tar -xzf wordpress-6.0-fr_FR.tar.gz && rm wordpress-6.0-fr_FR.tar.gz
RUN	chown -R root:root /var/www/wordpress

RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar

RUN chmod +x wp-cli.phar
RUN mv wp-cli.phar /usr/local/bin/wp

COPY ./conf/main.sh /
RUN chmod 777 /main.sh

RUN sed -i "s/listen = \/run\/php\/php8.2-fpm.sock/listen = ${WP_PORT}/" /etc/php/8.2/fpm/pool.d/www.conf

CMD [ "/main.sh" ]

EXPOSE ${WP_PORT}