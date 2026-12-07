#!/bin/bash

echo "Configuring SSH and firewall"

#Configure SSH security
sudo mkdir -p /etc/ssh/sshd_config.d

cat <<EOF | sudo tee /etc/ssh/sshd_config.d/company.conf
PubkeyAuthentication yes
PasswordAuthentication yes
PermitRootLogin no
AllowGroups admins developers finance hr
EOF

#Configure firewall
sudo ufw allow OpenSSH
sudo ufw --force enable

sudo systemctl restart ssh

echo "Network security configuration complete."
