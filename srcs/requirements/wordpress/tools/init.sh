#!/bin/bash

if [ ! -f wp ]; then
curl -o wp https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
chmod +x wp
fi


if [ ! -f wp-config.php ]; then

cd /var/www/html
wp core download --allow-root
wp config create \
    --dbname="$DB_NAME" \
    --dbuser="$DB_USER" \
    --dbpass="$DB_PASS" \
    --dbhost="$DB_HOST" \
    --allow-root 
wp core install \
    --url="http://$DOMAIN_NAME" \
    --title="WP_TITLE" \
    --admin_user="WP_ADMIN_USER" \
    --admin_password="WP_ADMIN_PASSWORD" \
    --admin_email="WP_ADMIN_EMAIL" \
    --allow-root
wp user create \
    --user_login="$WP_USER_LOGIN" \
    --user_pass="$WP_USER_PASSWORD" \
    --user_email="WP_USER_EMAIL" \
    --role="author" \
    --allow-root


fi