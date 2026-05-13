# Base image
FROM debian:12

# Install Nginx and OpenSSL
RUN apt-get update && apt-get install -y nginx openssl 

# Create certificates directory
RUN mkdir -p /etc/nginx/certs/

# Generate SSL certificate
RUN openssl req -x509 -nodes -days 365 -newkey rsa:4096 -keyout /etc/nginx/certs/server.key -out /etc/nginx/certs/server.crt -subj '/CN=ynadime.42.fr'

# Copy Nginx configuration
COPY ./conf/nginx.conf /etc/nginx/sites-available/default

# Run Nginx
ENTRYPOINT [ "nginx", "-g", "daemon off;" ]