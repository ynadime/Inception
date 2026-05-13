#!/bin/bash
# MariaDB initialization
set -e

# Create socket directory
mkdir -p /var/run/mysqld/ && chown -R mysql:mysql /var/run/mysqld/

# Start MariaDB without network access
mysqld --skip-networking  --user=mysql &

# Wait for MariaDB to start
until mysqladmin ping --silent; do
    sleep 1
done

# Create database and user
mysql -u root << EOF

CREATE DATABASE IF NOT EXISTS ${DB_NAME};
CREATE USER IF NOT EXISTS '${DB_USER}'@'%' IDENTIFIED BY '${DB_PASS}';
FLUSH PRIVILEGES;
GRANT ALL PRIVILEGES ON ${DB_NAME}.* TO '${DB_USER}'@'%';

EOF

# Shutdown temporary instance
mysqladmin -u root shutdown

# Start MariaDB in foreground
exec mysqld --user=mysql