#!/bin/bash

set -e

# Log everything
exec > /var/log/user-data.log 2>&1

echo "=== Updating system ==="
apt-get update -y

echo "=== Installing dependencies ==="
apt-get install -y ca-certificates curl gnupg lsb-release

echo "=== Installing Docker ==="
install -m 0755 -d /etc/apt/keyrings

curl -fsSL https://download.docker.com/linux/ubuntu/gpg \
  | gpg --dearmor -o /etc/apt/keyrings/docker.gpg

chmod a+r /etc/apt/keyrings/docker.gpg

echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
  https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo $VERSION_CODENAME) stable" \
  > /etc/apt/sources.list.d/docker.list

apt-get update -y

apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

echo "=== Enabling Docker ==="
systemctl enable docker
systemctl start docker

echo "=== Allow ubuntu user to run docker without sudo ==="
usermod -aG docker ubuntu

echo "=== setting project ownership ==="
chown -R ubuntu:ubuntu /home/ubuntu/auth-api

echo "=== Running docker-compose ==="
cd /home/ubuntu/auth-api

# OPTIONAL: pull latest images if using registry
# docker compose pull

docker compose up -d --build

echo "=== Done ==="
