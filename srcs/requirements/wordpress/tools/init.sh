#!/bin/bash

if [ ! -f /var/www/html/wp-config.php ]; then

wp core download --allow-root
wp config create \
    --dbname="$DB_NAME" \
    --dbuser="$DB_USER" \
    --dbpass="$DB_PASS" \
    --dbhost="$DB_HOST" \
    --allow-root 
wp core install \
    --url="http://$DOMAIN_NAME" \
    --title="$WP_TITLE" \
    --admin_user="$WP_ADMIN_USER" \
    --admin_password="$WP_ADMIN_PASSWORD" \
    --admin_email="$WP_ADMIN_EMAIL" \
    --allow-root
wp user create "$WP_USER_LOGIN" "$WP_USER_EMAIL" --role="author" --user_pass="$WP_USER_PASSWORD" --allow-root
wp config set WP_REDIS_HOST redis --allow-root
wp config set WP_REDIS_PORT 6379 --allow-root
wp plugin install redis-cache --allow-root --activate
wp redis enable --allow-root

fi

chown -R www-data:www-data /var/www/html

exec php-fpm8.2 -F