#!/bin/bash

SAMBA_USER="${SAMBA_USER:-smbuser}"
SAMBA_PASS="${SAMBA_PASS:-smbpass}"

echo "setting up samba user: $SAMBA_USER"

adduser -D -H -s /sbin/nologin -G root "$SAMBA_USER" > /dev/null 2>&1

(echo "$SAMBA_PASS"; echo "$SAMBA_PASS") | smbpasswd -a -s "$SAMBA_USER" > /dev/null 2>&1

smbpasswd -e "$SAMBA_USER" > /dev/null 2>&1

echo "samba user setup complete. starting samba services."

smbd -F --no-process-group

echo "samba started"

