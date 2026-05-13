# Base image
FROM debian:12

# Install PHP and dependencies
RUN apt-get update && apt-get install -y php8.2 php8.2-mysqli wget

# Set working directory
WORKDIR /var/www/html

# Download Adminer
RUN wget https://www.adminer.org/latest.php -O index.php

# Run PHP server
ENTRYPOINT ["php8.2", "-S", "0.0.0.0:8080"]