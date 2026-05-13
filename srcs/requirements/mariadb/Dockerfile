# Base image
FROM debian:12

# Install MariaDB
RUN apt-get update && apt-get install -y mariadb-server

# Copy initialization script
COPY ./tools/init.sh /usr/local/bin/init.sh

# Copy configuration file
COPY ./conf/mariadb.cnf /etc/mysql/mariadb.cnf

# Set working directory
WORKDIR /usr/local/bin/

# Make script executable
RUN chmod +x /usr/local/bin/init.sh

# Run initialization script
ENTRYPOINT ["./init.sh"]