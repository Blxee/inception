WP_VOLUME = /home/atahiri-/data/wordpress
DB_VOLUME = /home/atahiri-/data/mysql

all: up

up: $(WP_VOLUME) $(DB_VOLUME)
	docker compose -f srcs/docker-compose.yml up -d  --build

down:
	docker compose -f srcs/docker-compose.yml down -v

$(WP_VOLUME):
	mkdir -p $@

$(DB_VOLUME):
	mkdir -p $@

clean:
	sudo rm -rf $(WP_VOLUME) $(DB_VOLUME)

re: down up

.PHONY: all up down re
.SILENT:
