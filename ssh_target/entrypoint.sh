#!/usr/bin/env bash
# start apache in background then sshd in foreground
service apache2 start
# configure sshd minimal
if ! grep -q "^PermitRootLogin" /etc/ssh/sshd_config; then
  sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin no/' /etc/ssh/sshd_config
fi
if ! grep -q "^PasswordAuthentication" /etc/ssh/sshd_config; then
  sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config
fi
/usr/sbin/sshd -D
