FROM alpine:3.24.4

RUN apk add --no-cache php-fpm php85-mysqli

RUN mkdir -p /var/log/php-fpm
RUN mkdir -p /wordpress_temp /script

RUN cd /wordpress_temp \
&& wget https://wordpress.org/latest.tar.gz \
&& tar -xzvf latest.tar.gz && rm latest.tar.gz

COPY conf/www.conf /etc/php85/php-fpm.d/www.conf
COPY tools/entrypoint.sh /script/entrypoint.sh
RUN chmod +x /script/entrypoint.sh

ENTRYPOINT ["/script/entrypoint.sh"]
