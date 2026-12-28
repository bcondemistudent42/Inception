FROM alpine:3.24.4

RUN apk add --no-cache \
    php85 \
    php85-fpm \
    php85-mysqli \
    php85-phar \
    php85-ctype \
    php85-curl \
    php85-dom \
    php85-exif \
    php85-fileinfo \
    php85-gd \
    php85-iconv \
    php85-intl \
    php85-mbstring \
    php85-openssl \
    php85-session \
    php85-xml \
    php85-zip \
    mariadb-client

RUN mkdir -p /var/log/php-fpm
RUN mkdir -p /wordpress_temp /script

RUN cd /wordpress_temp \
&& wget https://wordpress.org/latest.tar.gz \
&& tar -xzvf latest.tar.gz && rm latest.tar.gz

COPY conf/www.conf /etc/php85/php-fpm.d/www.conf
COPY tools/entrypoint.sh /script/entrypoint.sh
RUN chmod +x /script/entrypoint.sh

ENTRYPOINT ["/script/entrypoint.sh"]
