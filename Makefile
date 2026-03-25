NAME 				= inception
DOCKER				= docker
DOCKER_COMPOSE 		= ${DOCKER}-compose
DOCKER_COMPOSE_PATH = ./srcs/docker-compose.yml
ENV_FILE			= ./srcs/.env

all: up

up:
	${DOCKER_COMPOSE} -f ${DOCKER_COMPOSE_PATH} --env-file ${ENV_FILE} up -d

re: fclean all

start:
	${DOCKER_COMPOSE} -f ${DOCKER_COMPOSE_PATH} start

stop:
	${DOCKER_COMPOSE} -f ${DOCKER_COMPOSE_PATH} stop

down:
	${DOCKER_COMPOSE} -f ${DOCKER_COMPOSE_PATH} down

clean:
	${DOCKER_COMPOSE} -f ${DOCKER_COMPOSE_PATH} down -v

logs:
	${DOCKER_COMPOSE} -f ${DOCKER_COMPOSE_PATH} logs

status:
	${DOCKER} ps

fclean:
	@${DOCKER_COMPOSE} -f ${DOCKER_COMPOSE_PATH} down --rmi all -v

.PHONY: all clean fclean re up down status start stop
