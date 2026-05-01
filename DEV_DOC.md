# Developer Documentation - Inception Project

## Overview

This document provides technical information for developers who want to understand the project architecture, set up a development environment, and contribute to the Inception project.

---

## Project Structure

```
Inception/
├── Makefile                          # Build and deployment automation
├── .git/                             # Git repository metadata
├── .gitignore                        # Git ignore rules
├── README.md                         # Main project documentation
├── USER_DOC.md                       # User/Administrator documentation
├── DEV_DOC.md                        # Developer documentation (this file)
└── srcs/
    ├── docker-compose.yml            # Main Docker Compose configuration
    ├── .env                          # Environment variables and secrets
    └── requirements/
        ├── mariadb/
        │   ├── Dockerfile
        │   ├── conf/
        │   │   └── mariadb.cnf
        │   └── tools/
        │       └── init.sh
        ├── nginx/
        │   ├── Dockerfile
        │   └── conf/
        │       └── nginx.conf
        ├── wordpress/
        │   ├── Dockerfile
        │   └── tools/
        │       └── init.sh
        └── bonus/
            ├── adminer/
            │   └── Dockerfile
            ├── cadvisor/
            │   └── Dockerfile
            ├── ftp/
            │   ├── Dockerfile
            │   ├── conf/
            │   │   └── vsftpd.conf
            │   └── tools/
            │       └── init.sh
            ├── portainer/
            │   └── Dockerfile
            ├── redis/
            │   └── Dockerfile
            └── website/
                ├── Dockerfile
                ├── conf/
                │   └── nginx.conf
                └── tools/
                    └── index.html
```

---

## Environment Setup

### Prerequisites

- **Docker:** Version 20.10 or higher
  ```bash
  docker --version
  ```

- **Docker Compose:** Version 1.29 or higher
  ```bash
  docker-compose --version
  ```

- **Git:** Version 2.25 or higher
  ```bash
  git --version
  ```

- **Make:** For build automation
  ```bash
  make --version
  ```

- **Linux/Unix System:** macOS, Linux, or WSL2 on Windows

### Installation (Ubuntu/Debian)

```bash
# Install Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh

# Add current user to docker group
sudo usermod -aG docker $USER
newgrp docker

# Install Docker Compose
sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# Verify installations
docker --version
docker-compose --version
```

### Initial Configuration

1. **Clone the repository:**
   ```bash
   git clone <repository_url>
   cd Inception
   ```

2. **Create data directories:**
   ```bash
   mkdir -p ~/data/wp
   mkdir -p ~/data/db
   chmod 755 ~/data/wp
   chmod 755 ~/data/db
   ```

3. **Configure environment variables:**
   ```bash
   cd srcs
   cp .env.example .env  # If example exists, or create from scratch
   nano .env             # Edit with your values
   ```

   **Required .env variables:**
   ```bash
   # WordPress Configuration
   WP_TITLE=Inception
   WP_ADMIN_USER=<your_admin_username>
   WP_ADMIN_PASSWORD=<your_secure_password>
   WP_ADMIN_EMAIL=<your_email@example.com>
   WP_USER_LOGIN=<regular_user_username>
   WP_USER_PASSWORD=<user_password>
   WP_USER_EMAIL=<user_email@example.com>
   
   # Database Configuration
   DB_HOST=mariadb
   DB_NAME=<database_name>
   DB_USER=<database_user>
   DB_PASS=<database_password>
   
   # FTP Configuration
   FTP_USER=<your_ftp_username>
   FTP_PASS=<your_ftp_password>
   
   # Domain
   DOMAIN_NAME=<your_domain_name>
   ```

4. **Configure hosts file (optional, for domain):**
   ```bash
   sudo nano /etc/hosts
   # Add: 127.0.0.1  ynadime.42.fr
   ```

5. **Return to root directory:**
   ```bash
   cd ..
   ```

---

## Building and Launching

### Using Makefile

The Makefile provides convenient commands for project management:

```bash
# Build and start all services
make up

# Stop all services (keeps volumes)
make down

# Stop containers
make stop

# Start stopped containers
make start

# Restart all services
make restart

# View container status
make ps

# View logs
make logs

# Clean containers
make clean

# Full cleanup (includes images, networks, volumes)
make fclean

# Clean and rebuild
make re
```

### Using Docker Compose Directly

If Makefile is not configured:

```bash
cd srcs

# Build images
docker-compose build

# Build and start services in background
docker-compose up -d

# View status
docker-compose ps

# View logs
docker-compose logs -f

# Stop services
docker-compose down

# Stop services and remove volumes
docker-compose down -v
```

### First-Time Setup

```bash
# Navigate to project
cd Inception

# Create data directories
mkdir -p ~/data/wp ~/data/db

# Start all services
make up

# Wait for MariaDB to initialize (30-60 seconds)
sleep 45

# Verify all services are running
make ps
```

---

## Container and Volume Management

### Useful Docker Commands

**View all containers:**
```bash
docker ps -a
```

**View container logs (real-time):**
```bash
docker-compose -f srcs/docker-compose.yml logs -f SERVICE_NAME
```

**Execute command in container:**
```bash
docker-compose -f srcs/docker-compose.yml exec SERVICE_NAME COMMAND
```

**Example: Connect to WordPress container:**
```bash
docker-compose -f srcs/docker-compose.yml exec wordpress bash
```

**Example: Connect to MariaDB:**
```bash
docker-compose -f srcs/docker-compose.yml exec mariadb mysql -u <DB_USER> -p<DB_PASS>
```

**View resource usage:**
```bash
docker stats
```

**Inspect container details:**
```bash
docker inspect CONTAINER_ID_OR_NAME
```

### Volume Management

**View all volumes:**
```bash
docker volume ls
```

**Inspect specific volume:**
```bash
docker volume inspect inception_wp
docker volume inspect inception_db
```

**List volume contents:**
```bash
docker volume inspect inception_wp --format='{{.Mountpoint}}'
# Output shows local path, e.g., /home/ynadime/data/wp
```

**Backup volume data:**
```bash
# WordPress volume
tar -czf wp-backup.tar.gz ~/data/wp/

# Database volume
tar -czf db-backup.tar.gz ~/data/db/
```

**Restore volume data:**
```bash
# Remove current volume
rm -rf ~/data/wp/*
rm -rf ~/data/db/*

# Extract backup
tar -xzf wp-backup.tar.gz -C ~/
```

**Remove specific volume (data will be lost):**
```bash
docker-compose -f srcs/docker-compose.yml down -v
# Or just the volume
docker volume rm inception_wp
```

---

## Data Storage and Persistence

### Volume Locations

The project uses bind mounts to persist data on the host system:

**WordPress Data:**
- **Host Path:** `/home/ynadime/data/wp/`
- **Container Path:** `/var/www/html`
- **Persistence:** Data survives container restart
- **Contents:** WordPress core, themes, plugins, uploads

**Database Data:**
- **Host Path:** `/home/ynadime/data/db/`
- **Container Path:** `/var/lib/mysql`
- **Persistence:** MariaDB data survives container restart
- **Contents:** All database files, logs, configuration

### Data Flow

```
┌─────────────────┐
│ Host System     │
│ ~/data/wp       │──────────┬────────────────────┐
│ ~/data/db       │          │                    │
└─────────────────┘          │                    │
                             ▼                    ▼
┌──────────────────────────────────────────────────────┐
│        Docker Container Volumes                      │
├──────────────────────────────────────────────────────┤
│  WordPress Container        │  MariaDB Container    │
│  /var/www/html ◄────────────┤  /var/lib/mysql ◄─   │
│  (mounted from ~/data/wp)   │  (mounted from ~/data/db) │
└──────────────────────────────────────────────────────┘
```

### Database Persistence

MariaDB is configured to store data in:
- **InnoDB data:** `/var/lib/mysql/ibdata1`
- **Database tables:** `/var/lib/mysql/db/`
- **Logs:** `/var/lib/mysql/mariadb.log`

On container restart, MariaDB automatically recovers from stored files.

### WordPress Persistence

WordPress files are stored directly in the bind mount:
- **Core files:** `/home/ynadime/data/wp/wp-admin/`, `wp-includes/`, etc.
- **Themes:** `/home/ynadime/data/wp/wp-content/themes/`
- **Plugins:** `/home/ynadime/data/wp/wp-content/plugins/`
- **Uploads:** `/home/ynadime/data/wp/wp-content/uploads/`

All files are immediately accessible from the host system.

### Network and Data Isolation

The custom bridge network `inception` provides:
- Internal service discovery via container names
- Isolation from host network except mapped ports
- Service-to-service communication without exposing to the internet

```
External Network (Host)
│
├─────────────────────────────────────────────────────┐
│                                                     │
▼ (Port 443)                                          ▼ (Port 21)
NGINX ◄─────────────────────► WordPress ◄──────► FTP
  │                             │                 │
  └─────────────────────────────┴─────────────────┘
        Internal Bridge Network: inception
        │
        ├─► MariaDB (internal only)
        ├─► Redis (internal only)
        ├─► Adminer (internal only)
        └─► Portainer (port 9443)
```

---

## Dockerfile Overview

### MariaDB Dockerfile

**Location:** `srcs/requirements/mariadb/Dockerfile`

- **Base:** `mariadb:latest`
- **Entrypoint:** Default MariaDB init
- **Config:** `conf/mariadb.cnf` for optimizations
- **Scripts:** `tools/init.sh` for database initialization

### NGINX Dockerfile

**Location:** `srcs/requirements/nginx/Dockerfile`

- **Base:** `nginx:latest`
- **Config:** `conf/nginx.conf` for reverse proxy setup
- **SSL:** Self-signed certificates for HTTPS
- **Purpose:** Reverse proxy for WordPress

### WordPress Dockerfile

**Location:** `srcs/requirements/wordpress/Dockerfile`

- **Base:** `wordpress:php-fpm`
- **Scripts:** `tools/init.sh` for WordPress installation
- **Dependencies:** PHP-FPM for container linking with NGINX
- **Purpose:** WordPress CMS application server

### Bonus Dockerfiles

- **Adminer:** Database management interface
- **Portainer:** Docker management UI
- **Cadvisor:** Container monitoring
- **FTP:** File transfer server with vsftpd
- **Redis:** In-memory caching service
- **Website:** Static website hosting

---

## Docker Compose Configuration

**File:** `srcs/docker-compose.yml`

Key sections:

### Services Definition

Each service specifies:
- `build:` Path to Dockerfile
- `image:` Image name
- `env_file:` Environment variables from `.env`
- `volumes:` Data persistence
- `networks:` Network attachment
- `depends_on:` Startup ordering
- `ports:` Port mapping
- `restart:` Restart policy

### Volumes Definition

```yaml
volumes:
  wp:
    driver: local
    driver_opts:
      type: none
      o: bind
      device: /home/ynadime/data/wp
  db:
    driver: local
    driver_opts:
      type: none
      o: bind
      device: /home/ynadime/data/db
```

### Networks Definition

```yaml
networks:
  inception:
    driver: bridge
```

---

## Development Workflow

### Making Changes

1. **Modify Dockerfile or configuration:**
   ```bash
   nano srcs/requirements/SERVICE_NAME/Dockerfile
   ```

2. **Rebuild service:**
   ```bash
   docker-compose -f srcs/docker-compose.yml build SERVICE_NAME
   ```

3. **Restart service:**
   ```bash
   docker-compose -f srcs/docker-compose.yml up -d SERVICE_NAME
   ```

4. **View changes:**
   ```bash
   docker-compose -f srcs/docker-compose.yml logs SERVICE_NAME
   ```

### Debugging

**View container filesystem:**
```bash
docker-compose -f srcs/docker-compose.yml exec SERVICE_NAME bash
```

**Check network connectivity between services:**
```bash
docker-compose -f srcs/docker-compose.yml exec nginx ping mariadb
docker-compose -f srcs/docker-compose.yml exec wordpress ping mariadb
```

**Monitor resource usage:**
```bash
docker stats
```

**Capture container network traffic:**
```bash
docker-compose -f srcs/docker-compose.yml exec SERVICE_NAME tcpdump -i eth0
```

### Testing Changes

1. **Build test image:**
   ```bash
   docker build -t test-image:latest srcs/requirements/SERVICE_NAME/
   ```

2. **Run test container:**
   ```bash
   docker run --rm -it test-image:latest bash
   ```

3. **Verify functionality:**
   ```bash
   # Inside container, test your changes
   ```

---

## Troubleshooting for Developers

### Build Fails

```bash
# Clear Docker cache and rebuild
docker-compose -f srcs/docker-compose.yml build --no-cache SERVICE_NAME
```

### Container Exits Immediately

```bash
# Check logs
docker-compose -f srcs/docker-compose.yml logs SERVICE_NAME

# Run interactively to see error
docker-compose -f srcs/docker-compose.yml run --rm SERVICE_NAME bash
```

### Database Connection Issues

```bash
# Test from WordPress container
docker-compose -f srcs/docker-compose.yml exec wordpress mysql -h mariadb -u user -psecret -e "SHOW DATABASES;"

# Check MariaDB logs
docker-compose -f srcs/docker-compose.yml logs mariadb
```

### Networking Issues

```bash
# Check network
docker network ls
docker network inspect inception

# Test DNS resolution
docker-compose -f srcs/docker-compose.yml exec wordpress nslookup mariadb
```

### Port Already in Use

```bash
# Check what's using the port
netstat -tuln | grep :443
netstat -tuln | grep :21

# Kill process or use different port
sudo fuser -k 443/tcp
```

---

## Best Practices

1. **Version Control:**
   - Don't commit `.env` file to version control
   - Use `.env.example` template for documentation
   - Always include `.env` in `.gitignore`

2. **Security:**
   - Change default credentials before production deployment
   - Use strong passwords
   - Never log sensitive data
   - Use Docker secrets for production

3. **Performance:**
   - Use multi-stage builds in Dockerfiles
   - Minimize layer count
   - Cache dependencies
   - Use `.dockerignore` to exclude unnecessary files

4. **Monitoring:**
   - Regularly check container health
   - Monitor resource usage
   - Keep logs for debugging
   - Use Cadvisor for performance insights

5. **Backup and Recovery:**
   - Regular backups of data directories
   - Document any custom configurations
   - Test restore procedures
   - Keep version history

---

## Useful References

- [Docker Documentation](https://docs.docker.com/)
- [Docker Compose Specification](https://docs.docker.com/compose/compose-file/)
- [MariaDB Documentation](https://mariadb.com/kb/en/)
- [NGINX Docs](https://nginx.org/en/docs/)
- [WordPress Plugin Development](https://developer.wordpress.org/plugins/)
- [Docker Best Practices](https://docs.docker.com/develop/dev-best-practices/)

