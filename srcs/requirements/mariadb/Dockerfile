FROM debian:bookworm

RUN apt-get update -y && apt upgrade
RUN apt-get install mariadb-server -y

COPY conf/50-server.cnf	/etc/mysql/mariadb.conf.d/50-server.cnf
COPY conf/setup.sh /

RUN chmod 777 /setup.sh

CMD [ "/setup.sh" ]

EXPOSE 3306