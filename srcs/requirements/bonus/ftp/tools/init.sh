#!/bin/sh
# FTP user initialization

# Create FTP user if it doesn't exist
if ! id $FTP_USER 2> /dev/null; then
    useradd -d /var/www/html $FTP_USER
    echo "$FTP_USER:$FTP_PASS" | chpasswd
fi

# Start VSFTPD
exec vsftpd /etc/vsftpd.conf