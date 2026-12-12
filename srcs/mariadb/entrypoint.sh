#!/bin/bash

set -e

mkdir -p /var/lib/mysql /run/mysqld
chown -R mysql:mysql /var/lib/mysql /run/mysqld

if [ ! -d /var/lib/mysql/mysql ]; then
    mariadb-install-db --user=mysql --datadir=/var/lib/mysql \
        --auth-root-authentication-method=socket --skip-test-db
fi

mariadbd-safe &

until mariadb-admin ping --silent
do
  sleep 1
done

mariadb -uroot -e "CREATE DATABASE IF NOT EXISTS $MARIA_DB_NAME;"
mariadb -uroot -e "CREATE USER IF NOT EXISTS '$MARIA_USER'@'%' IDENTIFIED BY '$(cat /run/secrets/maria_password)';"
mariadb -uroot -e "GRANT ALL PRIVILEGES ON $MARIA_DB_NAME.* TO '$MARIA_USER'@'%';"
mariadb -uroot -e "FLUSH PRIVILEGES;"

mariadb-admin -uroot shutdown

exec "$@"
