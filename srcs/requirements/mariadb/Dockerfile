FROM alpine:3.24.4

RUN apk add --no-cache mariadb mariadb-client && \
    mkdir -p /run/mysqld && \
    chown -R mysql:mysql /run/mysqld && \
    mkdir -p /script

COPY tools/entrypoint.sh /script/entrypoint.sh
RUN chmod +x /script/entrypoint.sh

ENTRYPOINT ["/script/entrypoint.sh"]