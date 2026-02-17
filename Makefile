NAME 				= Inception
DOCKER				= docker
DOCKER_COMPOSE 		= ${DOCKER}-compose
DOCKER_COMPOSE_PATH = ./srcs/docker-compose.yml

all:
	${DOCKER_COMPOSE} -f ${DOCKER_COMPOSE_PATH} build
re: fclean all

stop:
	${DOCKER_COMPOSE} -f  ${DOCKER_COMPOSE_PATH} stop

clean:
	${DOCKER_COMPOSE} -f  ${DOCKER_COMPOSE_PATH} down -v

fclean:
	${DOCKER} system prune -af

