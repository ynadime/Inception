# Base image
FROM debian:12

# Install dependencies
RUN apt-get update && apt-get install -y wget tar

# Download and install Portainer
RUN wget https://github.com/portainer/portainer/releases/download/2.39.1/portainer-2.39.1-linux-amd64.tar.gz \
&& tar -xzf portainer-2.39.1-linux-amd64.tar.gz -C /opt \
&& rm -f portainer-2.39.1-linux-amd64.tar.gz

# Run Portainer
ENTRYPOINT ["/opt/portainer/portainer"]