# Developer Documentation - Inception

## Environment Setup

### Prerequisites
- Docker (v20.10+)
- Docker Compose (v1.29+)
- Git
- Linux/macOS (WSL2 for Windows)

### Initial Configuration

1. **Clone repository**:
   ```bash
   git clone <url>
   cd Inception
   ```

2. **Create `.env` file** in `srcs/`:
   ```bash
   cat > srcs/.env << EOF
   DB_NAME=wordpress
   DB_USER=wordpress_user
   DB_PASSWORD=dev_password
   DB_ROOT_PASSWORD=root_password
   EOF
   ```

3. **Create data directories**:
   ```bash
   mkdir -p ~/data/wp ~/data/db
   chmod 755 ~/data/wp ~/data/db
   ```

4. **Add to `/etc/hosts`** (for ynadime.42.fr):
   ```bash
   echo "127.0.0.1 ynadime.42.fr" | sudo tee -a /etc/hosts
   ```

## Building and Launching

### Build and Start
```bash
# Build images and start containers
make up

# Full rebuild from scratch
make re
```

### Project Structure
```
Inception/
├── Makefile
├── README.md
├── USER_DOC.md
├── DEV_DOC.md
└── srcs/
    ├── docker-compose.yml
    ├── .env
    └── requirements/
        ├── nginx/
        ├── wordpress/
        ├── mariadb/
        └── bonus/
            ├── redis/
            ├── ftp/
            ├── adminer/
            ├── portainer/
            └── website/
```

### Service Startup Order
```
1. mariadb
2. wordpress (depends on mariadb)
3. nginx, ftp, adminer, redis, portainer, website (depend on wordpress)
```

Docker Compose handles dependencies automatically.

## Container Management

### View Status
```bash
make ps                              # List all containers
docker-compose -f srcs/docker-compose.yml ps -a
```

### View Logs
```bash
make logs                            # All services, follow mode
make logs | head -50                 # First 50 lines
docker-compose -f srcs/docker-compose.yml logs mariadb
docker-compose -f srcs/docker-compose.yml logs -f wordpress
```

### Interactive Access
```bash
# Access container shell
docker-compose -f srcs/docker-compose.yml exec wordpress bash

# Run single command
docker-compose -f srcs/docker-compose.yml exec mariadb mysql -u root -p wordpress

# Execute as specific user
docker-compose -f srcs/docker-compose.yml exec -u www-data wordpress whoami
```

### Restart Services
```bash
make restart                         # All services
docker-compose -f srcs/docker-compose.yml restart wordpress
docker-compose -f srcs/docker-compose.yml restart mariadb
```

## Volume Management

### List Volumes
```bash
docker volume ls
docker volume inspect inception_wp
```

### Bind Mount Data Locations
```bash
ls -la ~/data/wp                     # WordPress files
ls -la ~/data/db                     # MariaDB data
ls -la ~/data/db/mysql               # Database files
```

### Backup Volumes
```bash
# Backup WordPress
tar -czf backup_wp_$(date +%s).tar.gz ~/data/wp

# Backup Database
tar -czf backup_db_$(date +%s).tar.gz ~/data/db

# Backup both
tar -czf inception_backup_$(date +%Y%m%d).tar.gz ~/data/
```

### Restore From Backup
```bash
tar -xzf inception_backup_20240511.tar.gz
make down && make up
```

### Clean Volumes
```bash
# Keep containers, remove volumes only
docker volume rm inception_wp inception_db

# System-wide cleanup
docker system prune --volumes
```

## Network Management

### Inspect Network
```bash
docker network ls
docker network inspect inception
```

### Test Container Connectivity
```bash
# DNS resolution
docker-compose -f srcs/docker-compose.yml exec wordpress nslookup mariadb

# Ping between containers
docker-compose -f srcs/docker-compose.yml exec nginx ping wordpress

# Check container IP
docker-compose -f srcs/docker-compose.yml exec wordpress ip addr show
```

### Port Mapping Verification
```bash
# Check listening ports in nginx
docker-compose -f srcs/docker-compose.yml exec nginx netstat -tlnp

# Check from host
sudo lsof -i :443
sudo lsof -i :80
sudo lsof -i :8080
```

## Database Management

### Access Database CLI
```bash
docker-compose -f srcs/docker-compose.yml exec mariadb mysql -u root -p wordpress
```

### Common SQL Commands
```sql
SHOW DATABASES;
USE wordpress;
SHOW TABLES;
SELECT * FROM wp_users;
DESCRIBE wp_posts;
```

### Database Backup
```bash
# Mysqldump
docker-compose -f srcs/docker-compose.yml exec mariadb mysqldump -u root -p wordpress > backup.sql

# Export with gzip
docker-compose -f srcs/docker-compose.yml exec mariadb mysqldump -u root -p wordpress | gzip > backup.sql.gz
```

### Database Restore
```bash
# Restore from dump
docker-compose -f srcs/docker-compose.yml exec -T mariadb mysql -u root -p wordpress < backup.sql
```

## Configuration Files

### Edit Service Configuration

1. **Modify config file** (e.g., `srcs/requirements/nginx/conf/nginx.conf`)
2. **Rebuild container**:
   ```bash
   docker-compose -f srcs/docker-compose.yml build --no-cache nginx
   docker-compose -f srcs/docker-compose.yml up -d nginx
   ```

### View Current Config Inside Container
```bash
docker-compose -f srcs/docker-compose.yml exec nginx cat /etc/nginx/conf.d/default.conf
docker-compose -f srcs/docker-compose.yml exec mariadb cat /etc/mysql/my.cnf
```

## SSL/TLS Certificates

### Check Certificate
```bash
docker-compose -f srcs/docker-compose.yml exec nginx ls -la /etc/nginx/certs/
docker-compose -f srcs/docker-compose.yml exec nginx openssl x509 -text -noout -in /etc/nginx/certs/server.crt
```

### Regenerate Certificate
```bash
# Inside nginx container
docker-compose -f srcs/docker-compose.yml exec nginx bash
openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout /etc/nginx/certs/server.key -out /etc/nginx/certs/server.crt
```

## Dockerfile Modifications

### Rebuild Specific Service
```bash
# With cache
docker-compose -f srcs/docker-compose.yml build wordpress

# Without cache (clean rebuild)
docker-compose -f srcs/docker-compose.yml build --no-cache wordpress

# Rebuild and start
docker-compose -f srcs/docker-compose.yml up -d --build wordpress
```

### View Build History
```bash
docker history inception_wordpress
```

### Debug Dockerfile Build
```bash
docker build -t test-build srcs/requirements/wordpress/
```

## Monitoring and Debugging

### Resource Usage
```bash
docker stats                         # CPU, memory, network
docker stats --no-stream             # Single snapshot
```

### Inspect Container Details
```bash
docker inspect <container_id>
docker inspect <container_id> | grep -i ip
docker inspect <container_id> --format='{{.Mounts}}'
```

### View Process List
```bash
docker-compose -f srcs/docker-compose.yml top wordpress
docker-compose -f srcs/docker-compose.yml top mariadb
```

### Copy Files Between Host and Container
```bash
# Host to container
docker cp localfile.txt container_id:/path/in/container/

# Container to host
docker cp container_id:/path/in/container/file.txt ./localfile.txt
```

## Troubleshooting

### Services Won't Start
```bash
# Check logs
make logs | grep -i error

# Check specific service
docker-compose -f srcs/docker-compose.yml logs mariadb
```

### Port Already in Use
```bash
# Find process using port
sudo lsof -i :443

# Kill process
kill -9 <PID>

# OR change port in docker-compose.yml
```

### Container Crashes Immediately
```bash
# Check exit code
docker-compose -f srcs/docker-compose.yml ps

# View full logs
docker-compose -f srcs/docker-compose.yml logs wordpress

# Run container with interactive shell
docker run -it inception_wordpress /bin/bash
```

### Database Connection Issues
```bash
# Test from WordPress container
docker-compose -f srcs/docker-compose.yml exec wordpress mysql -h mariadb -u wordpress_user -p wordpress -e "SELECT 1;"

# Check MariaDB logs
docker-compose -f srcs/docker-compose.yml logs mariadb | grep -i error
```

### Permission Issues
```bash
# Fix data directory permissions
chmod 755 ~/data/wp ~/data/db
chmod 644 ~/data/wp/*

# Fix from inside container
docker-compose -f srcs/docker-compose.yml exec wordpress chown -R www-data:www-data /var/www/html
```

### Clean Rebuild
```bash
make fclean          # Full cleanup
make re              # Rebuild everything
```

## Quick Reference

| Task | Command |
|------|---------|
| Start | `make up` |
| Stop | `make down` |
| Logs | `make logs` |
| Status | `make ps` |
| Shell access | `docker-compose -f srcs/docker-compose.yml exec [service] bash` |
| Database | `docker-compose -f srcs/docker-compose.yml exec mariadb mysql -u root -p wordpress` |
| Rebuild | `make re` |
| Full cleanup | `make fclean` |

---

For end-user information, see [USER_DOC.md](USER_DOC.md)
