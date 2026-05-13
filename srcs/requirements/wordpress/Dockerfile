# Base image
FROM debian:12

# Install PHP and dependencies
RUN apt-get update && apt-get install -y php8.2 php8.2-fpm php8.2-mysqli curl

# Create WordPress directory
RUN mkdir -p /var/www/html && chown -R www-data:www-data /var/www/html

# Install WP-CLI
RUN curl -o /usr/local/bin/wp https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && chmod +x /usr/local/bin/wp

# Configure PHP-FPM to listen on port 9000
RUN sed -i 's|listen = /run/php/php8.2-fpm.sock|listen = 9000|' /etc/php/8.2/fpm/pool.d/www.conf

# Copy initialization script
COPY ./tools/init.sh /usr/local/bin/init.sh

# Make script executable
RUN chmod +x /usr/local/bin/init.sh

# Set working directory
WORKDIR /var/www/html

# Run initialization script
ENTRYPOINT ["/usr/local/bin/init.sh"]