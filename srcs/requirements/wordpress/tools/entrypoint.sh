#!/bin/sh
set -e

mkdir -p /var/www/html

if [ ! -f /var/www/html/index.php ]; then
    cp -r /wordpress_temp/wordpress/. /var/www/html/
    chown -R nobody:nobody /var/www/html
fi

exec php-fpm85 -F