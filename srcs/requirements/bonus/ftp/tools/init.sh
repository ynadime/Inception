#!/bin/sh

if ! id $FTP_USER > /dev/null; then
    useradd -m -d /var/www/html $FTP_USER
    echo "$FTP_USER:$FTP_PASS" | chpasswd
fi

exec vsftpd /etc/vsftpd.conf