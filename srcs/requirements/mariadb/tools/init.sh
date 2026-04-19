#!/bin/bash
set -e

mkdir -p /var/run/mysqld/ && chown -R mysql:mysql /var/run/mysqld/

mysqld --skip-networking  --user=mysql &

until mysqladmin ping --silent; do
    sleep 1
done

mysql -u root << EOF

CREATE DATABASE IF NOT EXISTS ${DB_NAME};
CREATE USER IF NOT EXISTS '${DB_USER}'@'%' IDENTIFIED BY '${DB_PASS}';
FLUSH PRIVILEGES;
GRANT ALL PRIVILEGES ON ${DB_NAME}.* TO '${DB_USER}'@'%';

EOF

mysqladmin -u root shutdown

exec mysqld --user=mysql