FROM alpine:3.24.4

RUN apk add --no-cache mariadb mariadb-client

RUN mkdir -p /run/mysqld
RUN chown mysql:mysql /run/mysqld
RUN mariadb-install-db --user=mysql --datadir=/var/lib/mysql

CMD ["mariadbd", "--user=mysql", "--datadir=/var/lib/mysql"]