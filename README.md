_This project has been created as part of the 42 curriculum by atahiri-._

# Inception

## Description:

Inception is a system administration project from the 42 curriculum. It uses Docker to virtualize several images into a small infrastructure of multiple interconnected and containerized services.

The stack runs NGINX (HTTPS/TLS 443 only), WordPress + php-fpm and MariaDB; plus bonus services: Redis (cache), FTP, Adminer, cAdvisor and a static website (Chess). Services talk over a dedicated Docker network and persist data on named volumes on the host.

## Instructions:

### Requirements:

* **Git**
* [**Docker.io**](https://www.docker.com/)
* **Docker Compose plugin**
* **Make**

### Setup & run:

1. Point the domain to your local IP:

   ```bash
   echo "127.0.0.1 atahiri-.42.fr" | sudo tee -a /etc/hosts
   ```

2. Create your configuration from the templates:

   ```bash
   mv srcs/secrets_example srcs/secrets
   mv srcs/env_example srcs/.env
   ```

   Then fill in the files in `srcs/secrets/` and `srcs/.env` (the WP admin username must not contain `admin`).

3. Build and run:

   ```bash
   make up
   ```

4. Access the website at [https://atahiri-.42.fr](https://atahiri-.42.fr) (self-signed cert, accept the warning). Admin panel: [https://atahiri-.42.fr/wp-admin](https://atahiri-.42.fr/wp-admin).

5. Stop:

   ```bash
   make down   # WARNING: docker compose down -v + deletes /home/atahiri-/data/*
   ```

See [USER_DOC.md](USER_DOC.md) (user guide) and [DEV_DOC.md](DEV_DOC.md) (developer setup) for details.

## Resources:

### Documentation:

The main source of documentation is official ones. the following sites were very useful:

* [**Docker Compose Reference**](https://docs.docker.com/reference/compose-file/)
* [**Docker CLI Reference**](https://docs.docker.com/reference/cli/docker/)
* [**Dockerfile Reference**](https://docs.docker.com/reference/dockerfile/)
* [**NGINX documentation**](https://nginx.org/en/docs/)
* [**WP-CLI commands**](https://developer.wordpress.org/cli/commands/)
* [**MariaDB KB**](https://mariadb.com/kb/en/documentation/)

### Articles:

* [**PHP-FPM documentation**](https://www.php.net/manual/en/install.fpm.php)
* [**nginx + TLS configuration**](https://nginx.org/en/docs/http/ngx_http_ssl_module.html)

### AI Usage:

**AI** was not used to write direct code or find instant solutions. the usage was limited to one of the following:

1. Research and info gathering.
2. Critique and alignment with best practices.
3. Fixing typos, enhancing language and presentation.
4. Generating examples for novel tools usage.

> All AI output was reviewed, tested and understood by the author.

## Project description:

### Docker Usage:

Each service runs in its own container, built locally from hand-written Dockerfiles based on `debian:bookworm` (penultimate stable Debian). Docker Compose orchestrates the services, network, secrets and volumes; the Makefile drives it (`make up` builds and starts everything). No `latest` tag, no ready-made service images.

### Source Usage:

* `Makefile` — entry point for building and running; creates `/home/atahiri-/data/{wordpress,mysql}`
* `srcs/docker-compose.yml` — services, network (`neet`), secrets, named volumes
* `srcs/.env` — non-sensitive variables (domain, DB name/user, WP and FTP user settings)
* `srcs/secrets/` — passwords as Docker secrets (not committed)
* `srcs/nginx/` — TLS reverse proxy config (TLSv1.2/1.3, only published port 443)
* `srcs/wordpress/`, `srcs/mariadb/` — Dockerfiles + boot scripts (WP-CLI install, DB init)
* `srcs/redis/`, `srcs/ftp/`, `srcs/adminer/`, `srcs/cadvisor/`, `srcs/chess/` — bonus services

### Design choices:

* Only NGINX is exposed (port 443, TLS only); bonus services are proxied through nginx (`/chess/`, `/adminer/`, `/cadvisor/`); FTP exposes 20/21 + passive range (allowed for bonus).
* Internal network `neet` with container name resolution (e.g. `wordpress:9000`); nothing else reachable from outside.
* Passwords use Docker secrets (`/run/secrets/`), not plain env vars; non-sensitive config uses `.env`.
* Named volumes (`wp_files`, `db_files`) bound to `/home/atahiri-/data/...` — named volumes managed by Docker, with data on the host where the subject requires.
* Self-initializing containers: MariaDB creates its datadir on first boot; WordPress downloads, installs and configures itself (Redis enabled) via WP-CLI.
* Two WordPress users: one admin (username without `admin`) and one regular user.
* Entrypoints `exec` the real daemons (no `tail -f` / `sleep infinity`); crashes are handled by `restart: unless-stopped`.

### comparison:

#### Virtual Machines vs Docker:

- virtual machine simulate the hardware and a guest OS.
- docker virtualizes only the OS layer (shares the host kernel), so containers are lighter, faster to start and easier to reproduce.

#### Secrets vs Environment Variables:

- secrets are files that docker binds inside the container (read-only, `/run/secrets/`), never shown in `docker inspect` — good for passwords.
- env vars are injected into the container environment and visible to `docker inspect` and any process — good for non-sensitive config only.

#### Docker Network vs Host Network:

- docker network connects the containers using a virtual bridge; each container gets its own IP and name resolution, ports stay private unless published.
- host network binds the open ports in the host os; no isolation and no per-container name resolution.

#### Docker Volumes vs Bind Mounts:

- volumes are managed internally by docker; named volumes persist data independently of containers.
- bind mounts are literal folders in the host os that are being mounted inside the container.
- bind mounts will fail if the folder does not exist.
- they are not portable.

This project uses named volumes whose host location is pinned to `/home/atahiri-/data/` via `driver_opts` (`type: none, o: bind`) — so the data persists where the subject requires while remaining named volumes from Docker's point of view.

