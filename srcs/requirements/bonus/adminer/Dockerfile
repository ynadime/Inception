FROM debian:12

RUN apt-get update && apt-get install -y php8.2 php8.2-mysqli wget

WORKDIR /var/www/html

RUN wget https://www.adminer.org/latest.php -O index.php


ENTRYPOINT ["php8.2", "-S", "0.0.0.0:8080"]