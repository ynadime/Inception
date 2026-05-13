# Base image
FROM debian:12

# Install Nginx
RUN apt-get update && apt-get install -y nginx 

# Copy Nginx configuration
COPY ./conf/nginx.conf /etc/nginx/sites-available/default

# Copy website files
COPY ./tools/index.html /var/www/html

# Run Nginx
ENTRYPOINT [ "nginx", "-g", "daemon off;" ]