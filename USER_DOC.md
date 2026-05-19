# Service used
- nginx: proxy open source here to redirect https request to wordpress site
- mariadb: SQL data base open source where wordpress is stored
- wordpress: open source web site service

# How to start and stop project
## with make
- make start: to start server
- make stop: to stop server

## with docker
- start server:
`docker compose -f ./srcs/docker-compose.yml start`
- stop server:
`docker compose -f ./srcs/docker-compose.yml stop`

# How to access to server and admin panel
type https://<login>.42.fr/wp-admin in your browser to access admin panel.
type `docker exec -it mariadb mariadb -u <admin_user> -p`
next type your password
and you access to mariadb panel and when you finished type `exit`

# How to locate and access credential
type https://<login>.42.fr/wp-login.php in your browser to log in.
type https://<login>.42.fr/wp-signup.php in your browser to sign up.

# How to see if services running successfully
## with make
- make status

## with docker
- docker ps
