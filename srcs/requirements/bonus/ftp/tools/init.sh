#!/bin/sh

if ! id $FTP_USER 2> /dev/null; then
    useradd -d /var/www/html $FTP_USER
    echo "$FTP_USER:$FTP_PASS" | chpasswd
fi

exec vsftpd /etc/vsftpd.conf