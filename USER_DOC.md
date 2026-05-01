# User Documentation - Inception Project

## Overview

The Inception stack is a comprehensive web infrastructure that runs WordPress with a complete database backend, web server, and additional management tools. This document guides end users and administrators on how to use and manage the system.

---

## Services Provided

The Inception stack provides the following services:

### Primary Services

1. **WordPress Website**
   - URL: `https://ynadime.42.fr` (HTTPS, port 443)
   - Primary content management system
   - Accessible via NGINX reverse proxy

2. **Database (MariaDB)**
   - Internal service for WordPress data storage
   - Not directly accessible from the internet
   - Runs on port 3306 (internal only)

3. **Web Server (NGINX)**
   - Handles all incoming web traffic
   - Provides HTTPS security
   - Serves WordPress and routes requests appropriately

### Bonus Services

4. **Adminer (Database Management)**
   - URL: `http://localhost:8080`
   - Web interface for database administration
   - Allows viewing and modifying database contents

5. **Portainer (Docker Management)**
   - URL: `https://localhost:9443`
   - Docker container and image management interface
   - Monitor container status and resource usage

6. **Cadvisor (Monitoring)**
   - URL: `http://localhost:8081`
   - Container performance and resource monitoring
   - Displays CPU, memory, and network statistics

7. **FTP Server**
   - Address: `localhost` or `127.0.0.1`
   - Port: 21 (standard FTP)
   - Passive mode ports: 21100-21110
   - Allows file upload/download to WordPress directory

8. **Redis Cache**
   - Internal service for caching
   - Improves WordPress performance
   - Not directly accessible (used internally)

9. **Static Website**
   - URL: `http://localhost:80` (HTTP, port 80)
   - Alternative website service
   - Bonus feature

---

## Starting and Stopping Services

### Start All Services

```bash
make up
```

This command will:
1. Build any images that don't exist
2. Create and start all containers
3. Establish networking between services
4. Initialize databases (on first run)

**Expected output:** All containers should reach "Up" state within 30 seconds.

### Stop All Services

```bash
make down
```

This command will:
1. Stop all running containers
2. Remove containers from Docker
3. Keep volumes intact (data is preserved)
4. Keep images stored for faster restart

### Pause Containers (Keep Running)

```bash
make stop
```

Stops containers without removing them.

### Resume Paused Containers

```bash
make start
```

Restarts previously stopped containers.

### Restart All Services

```bash
make restart
```

Restarts all containers cleanly.

---

## Accessing Services

### WordPress Website

**URL:** `https://<your_domain>` (check `DOMAIN_NAME` in `.env`)

If you haven't configured the domain in your `/etc/hosts` file:

1. Open `/etc/hosts` with administrator privileges:
   ```bash
   sudo nano /etc/hosts
   ```

2. Add this line:
   ```
   127.0.0.1  <your_domain>
   ```

3. Save and exit (Ctrl+X, Y, Enter in nano)

4. Access the domain from your `.env` file in your browser

**Note:** You may need to accept a self-signed certificate warning.

### WordPress Admin Panel

**URL:** `https://<your_domain>/wp-admin` (check `DOMAIN_NAME` in `.env`)

**Login Credentials:**
- Username: Check your `.env` file for `WP_ADMIN_USER`
- Password: Check your `.env` file for `WP_ADMIN_PASSWORD`

### Adminer (Database Interface)

**URL:** `http://localhost:8080`

**Login Credentials:**
- Server: `mariadb`
- Username: Check your `.env` file for `DB_USER`
- Password: Check your `.env` file for `DB_PASS`
- Database: Check your `.env` file for `DB_NAME`

### Portainer (Container Management)

**URL:** `https://localhost:9443`

- First-time access requires creating an admin user
- Provides visual interface for Docker container management
- Monitor resource usage and container logs

### Cadvisor (Monitoring)

**URL:** `http://localhost:8081`

- No login required
- Real-time container statistics
- CPU, memory, and network metrics

### FTP File Access

**Connection Details:**
- Host: `localhost` or `127.0.0.1`
- Port: `21`
- Username: Check your `.env` file for `FTP_USER`
- Password: Check your `.env` file for `FTP_PASS`
- Directory: WordPress root (`/var/www/html`)

**Using with Command Line:**
```bash
ftp localhost
# When prompted:
# Name: <your_ftp_username_from_.env>
# Password: <your_ftp_password_from_.env>
```

**Using GUI (FileZilla, WinSCP, etc.):**
- Protocol: FTP
- Host: localhost
- Port: 21
- Username: Check your `.env` file for `FTP_USER`
- Password: Check your `.env` file for `FTP_PASS`

---

## Credential Management

### All Credentials Summary

The following credentials are used throughout the system. They are stored in `srcs/.env`:

| Service | Username | Password | Email |
|---------|----------|----------|-------|
| WordPress Admin | `WP_ADMIN_USER` (.env) | `WP_ADMIN_PASSWORD` (.env) | `WP_ADMIN_EMAIL` (.env) |
| WordPress User | `WP_USER_LOGIN` (.env) | `WP_USER_PASSWORD` (.env) | `WP_USER_EMAIL` (.env) |
| Database Admin | `DB_USER` (.env) | `DB_PASS` (.env) | N/A |
| FTP User | `FTP_USER` (.env) | `FTP_PASS` (.env) | N/A |

### Changing Credentials

**To change WordPress credentials:**

1. Access WordPress Admin Panel: `https://ynadime.42.fr/wp-admin`
2. Go to Users → Profile (for current user)
3. Change password and email as needed
4. Update `srcs/.env` file to keep it in sync

**To change database credentials:**

1. Stop all services: `make down`
2. Edit `srcs/.env` file:
   ```bash
   nano srcs/.env
   ```
3. Update `DB_USER` and `DB_PASS` values
4. Remove database volume to reset:
   ```bash
   rm -rf ~/data/db/*
   ```
5. Restart services: `make up`

**To change FTP credentials:**

1. Edit `srcs/.env` file:
   ```bash
   nano srcs/.env
   ```
2. Update `FTP_USER` and `FTP_PASS` values
3. Restart FTP container:
   ```bash
   docker-compose -f srcs/docker-compose.yml restart ftp
   ```

⚠️ **WARNING:** Store `.env` file safely. It contains sensitive credentials. Never commit it to version control in production.

---

## Checking Service Status

### View All Container Status

```bash
make ps
```

Output shows:
- Container names
- Status (Up, Exited, etc.)
- Ports mapped
- Running processes

**Expected output for healthy system:**

```
NAME                  STATUS
inception-mariadb-1   Up 5 minutes
inception-nginx-1     Up 5 minutes
inception-wordpress-1 Up 5 minutes
inception-ftp-1       Up 5 minutes
inception-redis-1     Up 5 minutes
inception-adminer-1   Up 5 minutes
inception-portainer-1 Up 5 minutes
inception-cadvisor-1  Up 5 minutes
inception-website-1   Up 5 minutes
```

### View Service Logs

```bash
make logs
```

Shows real-time logs from all containers. Press `Ctrl+C` to exit.

### View Specific Service Logs

```bash
docker-compose -f srcs/docker-compose.yml logs wordpress
```

Replace `wordpress` with service name: `mariadb`, `nginx`, `ftp`, etc.

### Check Individual Services

**Check NGINX (Web Server):**
```bash
docker-compose -f srcs/docker-compose.yml exec nginx nginx -t
```

**Check WordPress (PHP Application):**
```bash
docker-compose -f srcs/docker-compose.yml exec wordpress curl http://localhost:80
```

**Check MariaDB (Database):**
```bash
docker-compose -f srcs/docker-compose.yml exec mariadb mysql -u <DB_USER> -p<DB_PASS> -e "SHOW DATABASES;"
```

---

## Troubleshooting Common Issues

### Website Not Accessible

1. **Check service status:**
   ```bash
   make ps
   ```
   All containers should show "Up" status.

2. **Verify NGINX is running:**
   ```bash
   docker-compose -f srcs/docker-compose.yml logs nginx
   ```

3. **Check hostname mapping (if using domain):**
   - Ensure `/etc/hosts` contains: `127.0.0.1  ynadime.42.fr`

4. **Check SSL certificate:**
   - Browser may warn about self-signed certificate; accept it to proceed

### Database Connection Failed

1. **Verify MariaDB container:**
   ```bash
   docker-compose -f srcs/docker-compose.yml logs mariadb
   ```

2. **Test database connection:**
   ```bash
   docker-compose -f srcs/docker-compose.yml exec wordpress mysql -h mariadb -u <DB_USER> -p<DB_PASS> -e "SHOW TABLES;"
   ```

3. **Check credentials in `.env`:**
   ```bash
   grep DB_ srcs/.env
   ```

### FTP Connection Failed

1. **Verify FTP service is running:**
   ```bash
   docker-compose -f srcs/docker-compose.yml logs ftp
   ```

2. **Check FTP credentials:**
   ```bash
   grep FTP_ srcs/.env
   ```

3. **Verify port availability:**
   ```bash
   netstat -tuln | grep 21
   ```

### High Resource Usage

1. **Check Cadvisor:**
   - Open `http://localhost:8081`
   - Identify resource-heavy containers

2. **View detailed stats:**
   ```bash
   docker stats
   ```

3. **Restart problematic container:**
   ```bash
   docker-compose -f srcs/docker-compose.yml restart CONTAINER_NAME
   ```

---

## Regular Maintenance

### Backup Data

The WordPress files and database are stored in:
- WordPress: `/home/ynadime/data/wp/`
- Database: `/home/ynadime/data/db/`

**Create backup:**
```bash
tar -czf inception-backup-$(date +%Y%m%d).tar.gz ~/data/
```

### Clean Up Old Logs

```bash
docker system prune -a --volumes
```

**Warning:** This removes unused containers, networks, and volumes.

### Update Services

1. Stop current services: `make down`
2. Pull latest changes: `git pull`
3. Rebuild and restart: `make up`

