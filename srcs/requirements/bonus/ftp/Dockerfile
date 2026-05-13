# Base image
FROM debian:12

# Install VSFTPD
RUN apt-get update && apt-get install -y vsftpd

# Create FTP directories
RUN mkdir -p /var/run/vsftpd/empty && chmod 555 /var/run/vsftpd/empty

# Copy initialization script
COPY ./tools/init.sh /usr/local/bin/init.sh

# Copy configuration file
COPY ./conf/vsftpd.conf /etc/vsftpd.conf

# Set working directory
WORKDIR /usr/local/bin/

# Make script executable
RUN chmod +x /usr/local/bin/init.sh

# Run initialization script
ENTRYPOINT [ "./init.sh" ]