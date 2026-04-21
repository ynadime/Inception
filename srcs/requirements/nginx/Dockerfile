FROM debian:12

RUN apt-get update && apt-get install -y nginx openssl 

RUN mkdir -p /etc/nginx/certs/

RUN openssl req -x509 -nodes -days 365 -newkey rsa:4096 -keyout /etc/nginx/certs/server.key -out /etc/nginx/certs/server.crt -subj '/CN=ynadime.42.fr'

COPY ./conf/nginx.conf /etc/nginx/sites-available/default

ENTRYPOINT [ "nginx", "-g", "daemon off;" ]