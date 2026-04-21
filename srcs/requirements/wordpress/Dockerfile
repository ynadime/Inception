FROM debian:12

RUN apt-get update && apt-get install -y php8.2 php8.2-fpm php8.2-mysql curl

RUN mkdir -p /var/www/html && chown -R www-data:www-data /var/www/html

RUN sed -i 's|listen = /run/php/php8.2-fpm.sock|listen = 9000|' /etc/php/8.2/fpm/pool.d/www.conf

COPY ./tools/init.sh /usr/local/bin/init.sh

WORKDIR /usr/local/bin/

RUN chmod +x init.sh

ENTRYPOINT ["./init.sh"]