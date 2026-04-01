# How to setup environement from scratch
to setup from scratch you have to set a .env (you can use the example.env
in srcs/requirements/ folder and rename it .env) after that modify the path
of the volumes in docker-compose.yml file in srcs/ folder (lines 53 and 59)
after that you can use the command `make` or
`docker compose -f ./srcs/requirements --env-file ./srcs/.env up -d` at the root of the project and add `172.0.0.1 <user>.42.fr` to `/etc/host` file

# How to build the server
Use the command `make`
or `docker compose -f ./srcs/requirements --env-file ./srcs/.env up -d`
or `docker compose -f ./srcs/requirements --env-file ./srcs/.env build`
if any issue use `make re` + delete the files of the volume to /home/$user/data/wordpress and /home/$user/data/mariadb

# List command to manage server containers
- make logs: to see the logs
- make status: to see if container correctly launch
- docker exec -it <container_name> <your_command>
- make fclean to delete the server 

# How to see where project is stored
The data of the server is stored in "/home/$user/data/"
