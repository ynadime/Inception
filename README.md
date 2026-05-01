*This project has been created as part of the 42 curriculum by ynadime.*

---

## Description

**Inception** is a comprehensive Docker project that sets up a complete web infrastructure using containerization. The project creates a fully functional WordPress website with a MariaDB database, NGINX web server, and several bonus services for enhanced functionality and monitoring.

The project demonstrates advanced Docker concepts and best practices, including multi-container orchestration, networking, volume management, and environment configuration. It provides a production-like setup that can be easily deployed and managed using Docker Compose.

---

## Instructions

### Prerequisites
- Docker and Docker Compose installed on your system
- Git installed
- Root or sudo access (for binding ports below 1024)
- Ability to modify `/etc/hosts` file (optional, for domain configuration)

### Compilation & Installation

1. **Clone the repository:**
   ```bash
   git clone <repository_url>
   cd Inception
   ```

2. **Configure environment variables:**
   - The `.env` file in `srcs/` contains all necessary configuration
   - Update credentials and domain name as needed

3. **Build and start the services:**
   ```bash
   make up
   ```

4. **Verify all services are running:**
   ```bash
   make ps
   ```

### Common Commands

- `make up` - Build and start all containers
- `make down` - Stop and remove all containers
- `make stop` - Stop all containers without removing them
- `make start` - Start stopped containers
- `make restart` - Restart all containers
- `make logs` - View container logs
- `make clean` - Remove containers and volumes
- `make fclean` - Full cleanup (includes images and networks)
- `make re` - Clean and rebuild everything

---

## Project Architecture & Docker Design

### Overview of Services

The Inception stack consists of the following microservices:

**Core Services:**
- **NGINX** - Reverse proxy and web server (HTTPS on port 443)
- **WordPress** - Content management system
- **MariaDB** - Relational database management system

**Bonus Services:**
- **Redis** - In-memory cache store
- **Adminer** - Database management interface (port 8080)
- **Portainer** - Docker container management UI (port 9443)
- **Cadvisor** - Container monitoring and analytics (port 8081)
- **FTP** - File transfer protocol server (port 21)
- **Website** - Static website serving (port 80)

### Docker vs Virtual Machines

| Aspect | Docker | Virtual Machines |
|--------|--------|-----------------|
| **Startup Time** | Seconds | Minutes |
| **Resource Usage** | Lightweight, shared kernel | Heavy, full OS per VM |
| **Portability** | Highly portable across systems | Less portable, OS-specific |
| **Isolation** | Process-level isolation | Complete OS isolation |
| **Image Size** | Megabytes | Gigabytes |
| **Performance Overhead** | Minimal | Significant |
| **Use Case** | Microservices, rapid deployment | Complete OS environments needed |

**Conclusion:** Docker was chosen for Inception because it provides lightweight containerization ideal for microservices architecture, faster deployment cycles, and better resource efficiency while maintaining sufficient isolation for production workloads.

### Secrets vs Environment Variables

| Aspect | Secrets | Environment Variables |
|--------|---------|----------------------|
| **Security** | Encrypted at rest, hidden from logs | Visible in plain text |
| **Use Case** | Sensitive data (passwords, API keys) | Non-sensitive config |
| **Docker Support** | Docker Secrets (Swarm mode) | Native support |
| **Our Implementation** | Stored in `.env` (for development) | Used for non-sensitive config |
| **Best Practice** | Use secrets management tools in production | Acceptable for non-sensitive values |

**Conclusion:** This project uses environment variables for all configuration including credentials. In production, dedicated secret management solutions (HashiCorp Vault, AWS Secrets Manager) should replace `.env` files.

### Docker Network vs Host Network

| Aspect | Docker Network (Bridge) | Host Network |
|--------|------------------------|-------------|
| **Isolation** | Containers isolated from host | Containers share host network |
| **Network Stack** | Separate network namespace | Uses host's network stack |
| **Port Mapping** | Required for external access | Direct port exposure |
| **Performance** | Slight overhead from bridge | Better performance |
| **Security** | Better isolation | Less isolated |
| **Our Choice** | Bridge network (inception) | Not used |

**Conclusion:** The project uses a custom bridge network (`inception`) to isolate containers, provide service discovery via container names, and maintain clear separation between internal and external networks.

### Docker Volumes vs Bind Mounts

| Aspect | Volumes | Bind Mounts |
|--------|---------|------------|
| **Management** | Docker-managed | OS filesystem-managed |
| **Portability** | More portable | Less portable |
| **Performance** | Optimized | Varies by OS |
| **Use Case** | Persistent data, databases | Development, configuration |
| **Our Implementation** | `wp` and `db` volumes | Used for mount points |
| **Backup** | Easier with Docker tools | Manual file backup |

**Conclusion:** The project uses named volumes for critical data (`wp` for WordPress files, `db` for MariaDB data) with bind mounts to local directories for data persistence across container restarts.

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

---

## Resources

### Official Documentation
- [Docker Documentation](https://docs.docker.com/)
- [Docker Compose Documentation](https://docs.docker.com/compose/)
- [WordPress Official](https://wordpress.org/)
- [MariaDB Documentation](https://mariadb.com/kb/en/)
- [NGINX Documentation](https://nginx.org/en/docs/)

### Tutorials & Guides
- [Docker Best Practices](https://docs.docker.com/develop/dev-best-practices/)
- [WordPress in Docker](https://hub.docker.com/_/wordpress)
- [NGINX Reverse Proxy Setup](https://nginx.org/en/docs/http/ngx_http_proxy_module.html)
- [Docker Networking](https://docs.docker.com/network/)

### Related Technologies
- [Redis Documentation](https://redis.io/documentation)
- [Portainer Documentation](https://docs.portainer.io/)
- [FTP Protocol Reference](https://tools.ietf.org/html/rfc959)

### How AI Was Used

AI was used to assist with:
- **Architecture Design**: Recommending Docker Compose structure and best practices
- **Documentation**: Creating comprehensive technical and user documentation
- **Configuration**: Generating Dockerfile and docker-compose.yml configurations
- **Troubleshooting**: Debugging containerization issues and network configuration problems
- **Best Practices**: Ensuring compliance with Docker security and performance standards
- **README Content**: Drafting comparison tables and technical explanations for Docker concepts

AI assisted in structuring the project for maximum maintainability while adhering to the 42 curriculum requirements.

