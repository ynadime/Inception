*This project has been created as part of the 42 curriculum by ynadime.*

## Description

Inception is a Docker infrastructure project that containerizes a complete web application stack. It deploys WordPress with MariaDB, Nginx, and additional services (Redis, FTP, Adminer, Portainer, static website) using Docker Compose.

The project teaches:
- How to orchestrate multiple containers with Docker Compose
- Container networking, volume management, and data persistence
- SSL/TLS configuration for secure web services
- Service dependencies and initialization scripts

## Instructions

### Prerequisites
- Docker and Docker Compose installed
- `.env` file in `srcs/` directory

### Quick Start

```bash
# Start all services
make up

# View logs
make logs

# Stop services
make down
```

### Available Commands

| Command | Purpose |
|---------|---------|
| `make up` | Start all services (build if needed) |
| `make down` | Stop all services |
| `make start` | Resume stopped services |
| `make stop` | Pause running services |
| `make restart` | Restart all services |
| `make logs` | View real-time service logs |
| `make ps` | List running containers |
| `make clean` | Remove containers and volumes |
| `make fclean` | Full system cleanup |
| `make re` | Clean rebuild everything |

### Service Access

- **WordPress**: https://ynadime.42.fr
- **Adminer** (DB admin): http://localhost:8080
- **Portainer** (Container management): https://localhost:9443
- **Bonus Website**: http://localhost
- **FTP**: localhost:21 (passive ports 21100-21110)

## Docker Architecture

### Virtual Machines vs Docker

| Aspect | VMs | Docker |
|--------|-----|--------|
| **Size** | GBs | MBs |
| **Boot time** | Minutes | Seconds |
| **Resource overhead** | High | Low |
| **Isolation** | Full OS isolation | Process isolation |

**Choice**: Docker provides lightweight, fast containerization ideal for microservices.

### Secrets vs Environment Variables

| Method | Best For |
|--------|----------|
| **Environment Variables** | Development, simple configs |
| **Secrets** | Production, sensitive data |

**Choice**: We use `.env` environment variables for development simplicity.

### Docker Network vs Host Network

| Network | Benefit |
|---------|---------|
| **Custom Bridge** | Isolated, secure container-to-container communication |
| **Host Network** | Direct port access, no isolation |

**Choice**: Custom `inception` bridge network isolates services securely.

### Docker Volumes vs Bind Mounts

| Type | Use Case |
|------|----------|
| **Bind Mounts** | Host file access (WordPress, MariaDB data) |
| **Docker Volumes** | Docker-managed storage (Portainer data) |

**Choice**: Bind mounts to `/home/ynadime/data/` for easy file access and backup.

## Services Explained

### Core Services
- **nginx**: Reverse proxy, handles HTTPS on port 443
- **wordpress**: PHP-FPM application server with WordPress CMS
- **mariadb**: MySQL-compatible database for persistent data

### Bonus Services
- **redis**: In-memory cache for performance
- **ftp**: File transfer service for content management
- **adminer**: Web interface for database administration
- **portainer**: Docker container management dashboard
- **website**: Static HTML website on port 80

All services run on the `inception` bridge network and automatically restart on failure.

## Data Storage

- **WordPress files**: `/home/ynadime/data/wp/` (bind mount)
- **Database files**: `/home/ynadime/data/db/` (bind mount)
- **Portainer data**: Docker-managed volume

Data persists when containers stop. Use `make clean` to delete volumes.

## Resources

### Documentation
- [Docker Official Docs](https://docs.docker.com/)
- [Docker Compose Reference](https://docs.docker.com/compose/)
- [Nginx Documentation](https://nginx.org/en/docs/)
- [WordPress Development](https://developer.wordpress.org/)
- [MariaDB Reference](https://mariadb.com/kb/)

### AI Usage

AI was used for:
- Generating optimized Dockerfiles for each service
- Creating Nginx configuration for WordPress FastCGI
- Designing docker-compose.yml service orchestration
- Writing shell initialization scripts for containers
- Troubleshooting container networking and volumes

---

For user instructions, see [USER_DOC.md](USER_DOC.md)
For developer setup, see [DEV_DOC.md](DEV_DOC.md)
