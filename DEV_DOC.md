# Prerequisites
Docker version 29.3.1 or above
Docker Compose 2.26.1-4 or above
GNU Make 4.4.1 or above

# How to setup environement from scratch
To setup from scratch you have to setup a `.env` (you can use the `example.env`
in `srcs/requirements/` folder and rename it `.env`) after that you can use the command `make` or
`docker compose -f ./srcs/requirements --env-file ./srcs/.env up -d` at the system's root and add `172.0.0.1 <user>.42.fr` and `172.0.0.1 www.<user>.42.fr` to `/etc/host` file

# How to build the server
Use the command `make`
or `docker compose -f ./srcs/requirements --env-file ./srcs/.env up -d`
or `docker compose -f ./srcs/requirements --env-file ./srcs/.env build`
if any issue use `make re` + delete the files of the volume to `/home/$user/data/wordpress` and `/home/$user/data/mariadb`

# List command to manage server containers
- make logs: to see the logs
- make status: to see if container correctly launch
- docker exec -it <container_name> <your_command>
- make fclean to delete the server 

# How to see where website's file is stored
The data of the server is stored in `/home/$user/data/`
