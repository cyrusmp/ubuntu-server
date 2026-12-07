#!/bin/bash

echo "Configuring departmental storage"

sudo mkdir -p /srv/company-data
sudo mkdir -p /srv/company-data/Developers
sudo mkdir -p /srv/company-data/Finance
sudo mkdir -p /srv/company-data/HR

sudo chown root:developers /srv/company-data/Developers
sudo chown root:finance /srv/company-data/Finance
sudo chown root:hr /srv/company-data/HR

sudo chmod 2770 /srv/company-data/Developers
sudo chmod 2770 /srv/company-data/Finance
sudo chmod 2770 /srv/company-data/HR

echo "Department storage setup complete."