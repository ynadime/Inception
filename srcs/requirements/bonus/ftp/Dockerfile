FROM debian:12

RUN apt-get update && apt-get install -y vsftpd

RUN mkdir -p /var/run/vsftpd/empty && chmod 555 /var/run/vsftpd/empty

COPY ./tools/init.sh /usr/local/bin/init.sh

COPY ./conf/vsftpd.conf /etc/vsftpd.conf

WORKDIR /usr/local/bin/

RUN chmod +x /usr/local/bin/init.sh

ENTRYPOINT [ "./init.sh" ]