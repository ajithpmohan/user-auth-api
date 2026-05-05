#!/bin/bash

set -e

# Log everything
exec > /var/log/user-data.log 2>&1

echo "=== Updating system ==="
sudo apt-get update -y

echo "=== Installing Node.js (system-wide) ==="
curl -fsSL https://deb.nodesource.com/setup_22.x | bash -
sudo apt-get install -y nodejs build-essential

echo "=== Setting ownership ==="
sudo chown -R ubuntu:ubuntu /home/ubuntu/api

echo "=== Installing dependencies ==="
cd /home/ubuntu/api
rm -rf node_modules
npm install

echo "=== Done ==="
