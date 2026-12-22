FROM alpine:3.24.4

RUN apk add php-fpm

RUN mkdir -p /var/log/php-fpm
RUN mkdir -p /usr/share/webapps/

RUN cd /usr/share/webapps/ \
    && wget https://wordpress.org/latest.tar.gz \
    && tar -xzvf latest.tar.gz && rm latest.tar.gz

# sudo mkdir /var/log/php-fpm
# sudo chown -R www-data:www-data /var/log/php-fpm
# sudo cp -f php.ini-production /opt/php5/etc/php.ini
# sudo chmod 644 /opt/php5/etc/php.ini
# sudo cp /opt/php5/etc/php-fpm.conf.default /opt/php5/etc/php-fpm.conf
# sudo cp -f sapi/fpm/init.d.php-fpm /etc/init.d/php-fpm
# sudo update-rc.d -f php-fpm defaults
# sudo chmod 755 /etc/init.d/php-fpm