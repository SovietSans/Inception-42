FROM debian:bookworm
ARG LOGIN
ARG CERTS_
ARG CERTS_KEY
ARG NGINX_PORT
ARG WP_PORT

RUN apt-get update -y && apt upgrade -y
RUN apt-get install nginx -y
RUN apt-get install curl -y

RUN mkdir -p /etc/nginx/ssl
RUN apt-get install openssl -y
RUN openssl req -x509 -nodes -out ${CERTS_} -keyout ${CERTS_KEY} -subj "/C=FR/ST=IDF/L=Paris/O=42/OU=42/CN=${LOGIN}.42.fr/UID=${LOGIN}"

RUN mkdir -p /var/run/nginx

COPY ./conf/nginx.conf /etc/nginx/nginx.conf
RUN sed -i "s/<login>/${LOGIN}/g" /etc/nginx/nginx.conf
RUN sed -i "s#<cert_>#${CERTS_}#g" /etc/nginx/nginx.conf
RUN sed -i "s#<wp_port>#${WP_PORT}#g" /etc/nginx/nginx.conf
RUN sed -i "s#<cert_key>#${CERTS_KEY}#g" /etc/nginx/nginx.conf
RUN sed -i "s#<nginx_port>#${NGINX_PORT}#g" /etc/nginx/nginx.conf

RUN chmod 777 /var/www/html
RUN chown -R www-data:www-data /var/www/html

CMD ["nginx", "-g", "daemon off;"]

EXPOSE ${NGINX_PORT}

