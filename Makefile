NAME 				= inception
DOCKER				= docker
DOCKER_COMPOSE 		= ${DOCKER}-compose
DOCKER_COMPOSE_PATH = ./srcs/docker-compose.yml

all: up

up:
	${DOCKER_COMPOSE} -f ${DOCKER_COMPOSE_PATH} up -d

re: fclean all

start:
	${DOCKER_COMPOSE} -f ${DOCKER_COMPOSE_PATH} start

stop:
	${DOCKER_COMPOSE} -f ${DOCKER_COMPOSE_PATH} stop

clean:
	${DOCKER_COMPOSE} -f ${DOCKER_COMPOSE_PATH} down -v

status:
	${DOCKER} ps

fclean:
	${DOCKER} system prune -af

