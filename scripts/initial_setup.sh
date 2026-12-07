#!/bin/bash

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

echo "Initial setup complete"