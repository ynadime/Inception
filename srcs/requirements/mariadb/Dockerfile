FROM debian:12

RUN apt-get update && apt-get install -y mariadb-server

COPY ./tools/init.sh /usr/local/bin/init.sh

COPY /etc/mysql/mariadb.cnf

RUN chmod +x /usr/local/bin/init.sh

ENTRYPOINT ["init.sh"]