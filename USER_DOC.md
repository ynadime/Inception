# User Documentation - Inception

## What You Can Do

This project provides a complete website infrastructure with:
- **WordPress website** - Content management system
- **Database** - Stores all your content
- **Backup tools** - Database admin panel and file transfer
- **Container dashboard** - Monitor all services

## Starting the Project

### First Time Setup

1. **Create configuration file** `srcs/.env`:
   ```
   DB_NAME=wordpress
   DB_USER=wordpress_user
   DB_PASSWORD=your_secure_password
   DB_ROOT_PASSWORD=your_root_password
   ```

2. **Create data folders**:
   ```bash
   mkdir -p ~/data/wp ~/data/db
   ```

3. **Start everything**:
   ```bash
   make up
   ```

Wait a few seconds for services to initialize. WordPress will be ready when you see "Ready for requests" in the logs.

## Stopping and Starting

### Stop everything (keep data)
```bash
make down
```

### Pause services (resume with `make start`)
```bash
make stop
```

### Resume paused services
```bash
make start
```

### Full restart
```bash
make restart
```

## Accessing Services

### WordPress Website
- **URL**: `https://ynadime.42.fr`
- **Important**: Use `https://`, not `http://`
- **Admin**: Go to `/wp-admin` to log in

### Database Admin (Adminer)
- **URL**: `http://localhost:8080`
- **Login with**:
  - Server: `mariadb`
  - Username: From your `.env` file
  - Password: From your `.env` file

### Container Management (Portainer)
- **URL**: `https://localhost:9443`
- **Purpose**: See all containers, their status, and logs

### File Transfer (FTP)
- **Server**: `localhost`
- **Port**: 21
- **Credentials**: From your `.env` file

### Static Website
- **URL**: `http://localhost`

## Managing Passwords

All passwords are in `srcs/.env`:
```
DB_PASSWORD=xxx          # Database user password
DB_ROOT_PASSWORD=xxx     # Database admin password
```

Keep this file safe and don't share it!

## Checking Everything Works

### See all running services
```bash
make ps
```

You should see all containers with status "Up".

### View what's happening
```bash
make logs
```

Press `Ctrl+C` to stop viewing logs.

### Check specific service
```bash
docker-compose -f srcs/docker-compose.yml logs mariadb
```

## Troubleshooting

| Problem | Solution |
|---------|----------|
| Can't connect to website | Use `https://`, not `http://` |
| Port already in use | Stop other services or change docker-compose.yml ports |
| Services won't start | Run `make logs` to see error messages |
| Database won't connect | Check `.env` file credentials match |
| Can't access Adminer | Make sure MariaDB is running: `make ps` |
| "Permission denied" on data folder | Run `chmod 755 ~/data/wp ~/data/db` |

## Backup Your Data

### Backup everything
```bash
tar -czf backup_$(date +%Y%m%d).tar.gz ~/data/
```

### Restore backup
```bash
tar -xzf backup_20240511.tar.gz
make down && make up
```

## Full Cleanup

### Remove only containers (keep data)
```bash
make down
```

### Remove everything including data (WARNING: deletes all data)
```bash
make clean
```

### Full system cleanup (WARNING: affects Docker system-wide)
```bash
make fclean
```

---

For technical setup, see [DEV_DOC.md](DEV_DOC.md)
