#!/bin/bash

echo "Creating SSH folders"

#Create SSH directories
for user in cyrus jonas jeanluca muhammad
do 
    sudo mkdir -p /home/$user/.ssh
    sudo touch /home/$user/.ssh/authorized_keys
    sudo chown -R $user:$user /home/$user/.ssh
    sudo chmod 700 /home/$user/.ssh
    sudo chmod 600 /home/$user/.ssh/authorized_keys
done

echo "SSH key infrastructure configured"