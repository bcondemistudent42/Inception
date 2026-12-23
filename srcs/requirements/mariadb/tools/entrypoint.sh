#!/bin/sh
set -e

chown -R mysql:mysql /var/lib/mysql /run/mysqld

if [  ! -d"/var/lib/mysql/mysql" ]; then
    mariadb-install-db --user=mysql --datadir=/var/lib/mysql
fi

exec mariadbd --user=mysql --datadir=/var/lib/mysql