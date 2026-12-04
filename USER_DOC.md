# User documentation

## Provided Services:

The containerized stack consists of **8** services which are:

| **Service**   | **Description**                                            | **Access**                                                             |
|---------------|------------------------------------------------------------|------------------------------------------------------------------------|
| **WordPress** | PHP blogging website                                       | [`https://atahiri-.42.fr/`](https://atahiri-.42.fr/)                   |
| **Nginx**     | web server to expose the rest of the service through https | [`https://atahiri-.42.fr/*`](https://atahiri-.42.fr/*)                 |
| **Chess**     | static chess website service                               | [`https://atahiri-.42.fr/chess/`](https://atahiri-.42.fr/chess/)       |
| **Adminer**   | database inspector service                                 | [`https://atahiri-.42.fr/adminer/`](https://atahiri-.42.fr/adminer/)   |
| **Cadvisor**  | container monitoring service                               | [`https://atahiri-.42.fr/cadvisor/`](https://atahiri-.42.fr/cadvisor/) |
| **FTP**       | file transfer service for wordpress                        | [`ftp://atahiri-.42.fr:21`](ftp://atahiri-.42.fr:21)                   |
| **MariaDB**   | Mysql database service                                     | N/a                                                                    |
| **Redis**     | database query caching service                             | N/a                                                                    |

## Start & Stop:

In order to start the containerized stack, simply run:

    make up

Or manually using:

    docker compose -f srcs/docker-compose.yml up -d  --build

And to stop the stack, run:

    make down

Or manually:

    docker compose -f srcs/docker-compose.yml down -v

## Accessing the website:

To access the website, make sure the stack is up and running then navigate to [`https://atahiri-.42.fr/`](https://atahiri-.42.fr/).

If you are an admin, navigate instead to [`https://atahiri-.42.fr/wp-admin`](https://atahiri-.42.fr/wp-admin).  
Then login using your admin credentials.

## Credentials.

### Locating credentials:

- All **non-sensitive** credentials are located in the [**srcs/.env**](srcs/.env) file.  
- Other **sensitive** credentials (such as passwords) are in [**srcs/secrets/**](srcs/secrets/) foler in file format.

### Managing credentials:

In order to update a credentials whether it be sensitive or not, simply _change its corresponding secret/variable_, then _restart the stack_ for changes to take effect using the following command:

    make re

## Service Health Check:

After starting the stack, you can verify that the service are running by simply excuting the following command:

    docker ps

You know the service are up when you see 8 lines with the name of each service, something like this:

    CONTAINER ID   IMAGE       COMMAND                  CREATED         STATUS         PORTS                                                                                                                      NAMES
    fd3f4c496acd   nginx       "nginx -g 'daemon of…"   7 minutes ago   Up 7 minutes   0.0.0.0:443->443/tcp, [::]:443->443/tcp                                                                                    srcs-nginx-1
    11832ed3ae40   wordpress   "/usr/local/bin/conf…"   7 minutes ago   Up 7 minutes   9000/tcp                                                                                                                   srcs-wordpress-1
    4a6e7ac5cef8   adminer     "apache2ctl -D FOREG…"   7 minutes ago   Up 7 minutes   80/tcp                                                                                                                     srcs-adminer-1
    9aab58cfcc8e   ftp         "/usr/local/bin/entr…"   7 minutes ago   Up 7 minutes   0.0.0.0:20-21->20-21/tcp, [::]:20-21->20-21/tcp, 0.0.0.0:30000-30009->30000-30009/tcp, [::]:30000-30009->30000-30009/tcp   srcs-ftp-1
    f288e10f3d26   redis       "redis-server /etc/r…"   7 minutes ago   Up 7 minutes   6379/tcp                                                                                                                   srcs-redis-1
    fc06c9251a03   chess       "python3 -m http.ser…"   7 minutes ago   Up 7 minutes   80/tcp                                                                                                                     srcs-chess-1
    763fdc5a58f1   cadvisor    "/usr/local/bin/cadv…"   7 minutes ago   Up 7 minutes   80/tcp                                                                                                                     srcs-cadvisor-1
    a69aa6d8755c   mariadb     "/usr/local/bin/entr…"   7 minutes ago   Up 7 minutes   3306/tcp                                                                                                                   srcs-mariadb-1
                                                                                                                            
