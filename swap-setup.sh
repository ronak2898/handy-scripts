#!/bin/bash

# Default swap size = 2G
SWAP_SIZE=${1:-2G}

echo "Creating swap of size: $SWAP_SIZE"

# Create swap file
sudo fallocate -l $SWAP_SIZE /swapfile

# Secure it
sudo chmod 600 /swapfile

# Make swap
sudo mkswap /swapfile

# Enable swap
sudo swapon /swapfile

# Make permanent
if ! grep -q "/swapfile" /etc/fstab; then
    echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab
fi

# Optimize swappiness
sudo sysctl vm.swappiness=10
if ! grep -q "vm.swappiness" /etc/sysctl.conf; then
    echo 'vm.swappiness=10' | sudo tee -a /etc/sysctl.conf
fi

# Show result
echo "Swap setup complete:"
free -h
