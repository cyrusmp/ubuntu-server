#!/bin/bash

echo "Creating users and groups"

sudo groupadd admins 2>/dev/null || true
sudo groupadd developers 2>/dev/null || true
sudo groupadd finance 2>/dev/null || true
sudo groupadd hr 2>/dev/null || true

sudo useradd -m -s /bin/bash cyrus 2>/dev/null || true
sudo useradd -m -s /bin/bash jonas 2>/dev/null || true
sudo useradd -m -s /bin/bash jeanluca 2>/dev/null || true
sudo useradd -m -s /bin/bash muhammad 2>/dev/null || true

sudo usermod -aG admins, sudo cyrus
sudo usermod -aG developers jonas
sudo usermod -aG finance jeanluca
sudo usermod -aG hr muhammad

echo "User management complete."
