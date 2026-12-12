# Developer documentation

The following guide is a step-by-step for setting up the stack from scratch.

## Setting up the environment:

### Prerequisites:

* [**Git**](https://git-scm.com/): For downlading the source code.
* [**Docker Engine**](https://docs.docker.com/engine/install/): The main engine for running the containers.
* [**Docker Compose Plugin**](https://docs.docker.com/compose/install/): The compose plugin.
* [**Make**](https://www.gnu.org/software/make/): The build tool.

### Configuration:

To configure the stack, you mainly want to work with two locations:

* [**secrets/**](srcs/secrets/): directory with files containing sensitive information.
* [**.env**](srcs/.env): file with environment variables for non-sensitive data.

These are not provided by default, instead you'll have to copy their templates located at:

* [**srcs/secrets_example/**](srcs/secrets_example/)
* [**srcs/env_example**](srcs/env_example)

Rename them using the following commands:

> if you want to access the site via a custom host name you can do the following: `echo "127.0.0.1 atahiri-.42.fr" >> /etc/hosts`

```bash
mv srcs/secrets_example srcs/secrets
mv srcs/env_example srcs/.env
```

Then fill all the fields to have the credentials you want.

### Secrets:

You will deal mainly with three secrets localed:

- `maria_password.txt`: The password for mariadb user.
- `wp_admin_password.txt`: The password for the wordpress admin user.
- `wp_password.txt`: The password for the wordpress user.
- `ftp_password.txt`: The ftp user password.

## Starting the stack:

After filling the configuration files in `.env` and `secrets/`, you can start the containerized stack using the following command:

    make up

Or you can use the docker command directly:

    docker compose -f srcs/docker-compose.yml up -d  --build

This will build and start the containers in the background.

And to stop the containers, run the following make rule:

    make down

Or the following docker compose command:

    docker compose -f srcs/docker-compose.yml down -v

## Management:

### Containers:

To list all running containers, run the following in your shell:

    docker ps

> Containers of the stack will most likely have a `srcs-` prepended to them due to the directory containing the compose file.

To run an interactive shell in a running container, run the following:

    docker exec -it <container-name> bash

And to stop a running containers simple run:

    docker kill <container-name>

### Volumes:

In order to list available volumes, run:

    docker volumes list

> The volumes of the stack will also have `src_` prepended to them.

## Project Data:

The project data is stored mainly on two volumes, `wp_files` and `db_files`.

| Volume       | Directory                       | Description                         |
|--------------|---------------------------------|-------------------------------------|
| **wp_files** | `/home/atahiri-/data/wordpress` | Contains all the wordpress files    |
| **db_files** | `/home/atahiri-/data/mysql`     | Contains the mariadb database files |
