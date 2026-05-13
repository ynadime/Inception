# Base image
FROM debian:12

# Install Redis
RUN apt-get update && apt-get install -y redis-server

# Run Redis server
ENTRYPOINT ["redis-server", "--bind", "0.0.0.0", "--protected-mode", "no"]
