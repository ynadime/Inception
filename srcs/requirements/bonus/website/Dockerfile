FROM debian:12

RUN apt-get update && apt-get install -y nginx 


COPY ./conf/nginx.conf /etc/nginx/sites-available/default
COPY ./tools/index.html /var/www/html

ENTRYPOINT [ "nginx", "-g", "daemon off;" ]