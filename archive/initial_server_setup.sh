#!/bin/bash

#Ubuntu server intial configuration

echo "Starting Ubuntu Server configuration..."

#Set server hostname
sudo hostnamectl set-hostname company-server

#Update Ubuntu packages
sudo apt update && sudo apt upgrade -y

#Install administration tools
sudo apt install -y \
    openssh-server \
    ufw \
    curl \
    wget \
    git \
    net-tools \
    htop \
    vim

#Enable SSH
sudo systemctl enable ssh
sudo systemctl start ssh

#Configure firewall
sudo ufw allow OpenSSH
sudo ufw --force enable

#Create company groups
sudo groupadd admins 2>/dev/null
sudo groupadd employees 2>/dev/null

#Create administrator account
sudo useradd -m -s /bin/bash cyrus 2>/dev/null
sudo usermod -aG admins,sudo cyrus

#Create employee accounts
sudo useradd -m -s /bin/bash jonas 2>/dev/null
sudo usermod -aG employees jonas

sudo useradd -m -s /bin/bash jeanluca 2>/dev/null
sudo usermod -aG employees jeanluca

sudo useradd -m -s /bin/bash muhammad 2>/dev/null
sudo usermod -aG employees muhammad

#Create shared company directory
sudo mkdir -p /srv/company-data
sudo chown root:employees /srv/company-data
sudo chmod 770 /srv/company-data

#Configure SSH security
sudo mkdir -p /etc/ssh/sshd_config.d

cat <<EOF | sudo tee /etc/ssh/sshd_config.d/company.conf
PubkeyAuthentication yes
PasswordAuthentication yes
PermitRootLogin no
AllowGroups employees admins
EOF

#Create SSH directories
for user in cyrus jonas jeanluca muhammad
do 
    sudo mkdir -p /home/$user/.ssh
    sudo touch /home/$user/.ssh/authorized_keys
    sudo chown -R $user:$user /home/$user/.ssh
    sudo chmod 700 /home/$user/.ssh
    sudo chmod 600 /home/$user/.ssh/authorized_keys
done

#Install team SSH public keys provided by teammates

#Restart SSH to apply configuration
sudo systemctl restart ssh

#Display server information
echo ""
echo "===== SERVER SUMMARY ====="
echo ""
echo "Hostname:"
hostname
echo ""
echo "IP Addresses:"
hostname -I
echo ""
echo "SSH Status:"
systemctl is-active ssh
echo ""
echo "Firewall Status:"
sudo ufw status
echo ""
echo "Shared Directory Information:"
ls -ld /srv/company-data
echo ""
echo "Created User Accounts:"
getent passwd | awk -F: '$3 >= 1000 {print $1}'
echo ""
echo "Team Members Can Connect Using:"
echo "ssh cyrus@<server-ip>"
echo "ssh jonas@<server-ip>"
echo "ssh jeanluca@<server-ip>"
echo "ssh muhammad@<server-ip>"
echo ""
echo "To view the server IP address later:"
echo "hostname -I"
echo ""
echo "Ubuntu server configuration complete"