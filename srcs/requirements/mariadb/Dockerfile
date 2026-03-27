FROM debian:bookworm

RUN apt-get update -y && apt upgrade
RUN apt-get install mariadb-server -y --no-install-recommends --no-install-suggests

COPY conf/50-server.cnf	/etc/mysql/mariadb.conf.d/50-server.cnf
COPY conf/setup.sh /

RUN chmod 755 /setup.sh

RUN mkdir -p /var/log/mysql && \
    chown -R mysql:mysql /var/lib/mysql /var/log/mysql && \
    chmod 755 /var/log/mysql

CMD [ "/setup.sh"]

EXPOSE 3306