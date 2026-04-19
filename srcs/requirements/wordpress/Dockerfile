FROM debian:12

RUN apt-get update && apt-get install -y php8.2 php8.2-fpm php8.2-mysql curl 

COPY ./tools/init.sh /usr/local/bin/init.sh

WORKDIR /usr/local/bin/

RUN chmod +x init.sh

ENTRYPOINT ["./init.sh"]