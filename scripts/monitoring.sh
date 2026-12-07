#!/bin/bash

#Display server information
echo ""
echo "===== SERVER STATUS ====="
echo ""
echo "Hostname:"
hostname
echo ""
echo "IP Addresses:"
hostname -I
echo ""
echo "Created User Accounts:"
getent passwd | awk -F: '$3 >= 1000 {print $1}'
echo ""
echo "Groups:"
getent group admins
getent group developers
getent group finance
getent group hr
echo ""
echo "Disk usage:"
df -h
echo ""
echo "Memory usage:"
free -h
echo ""
echo "System uptime:"
uptime
echo ""
echo "Firewall Status:"
sudo ufw status
echo ""
echo "SSH Status:"
systemctl is-active ssh
echo "Company storage:"
ls -ld /srv/company-data
