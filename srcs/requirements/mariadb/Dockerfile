FROM debian:12

RUN apt-get update && apt-get install -y mariadb-server

COPY ./tools/init.sh /usr/local/bin/init.sh

COPY ./conf/mariadb.cnf /etc/mysql/mariadb.cnf

WORKDIR /usr/local/bin/

RUN chmod +x /usr/local/bin/init.sh

ENTRYPOINT ["./init.sh"]