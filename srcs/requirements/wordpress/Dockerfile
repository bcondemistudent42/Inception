FROM alpine:3.24.4

RUN apk add php-fpm

RUN mkdir -p /var/log/php-fpm
RUN mkdir -p /usr/share/webapps/

RUN cd /usr/share/webapps/ \
&& wget https://wordpress.org/latest.tar.gz \
&& tar -xzvf latest.tar.gz && rm latest.tar.gz

COPY conf/www.conf /etc/php85/php-fpm.d/www.conf
CMD ["php-fpm85", "-F"]