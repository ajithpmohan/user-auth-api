#!/bin/bash
# This script sets up the systemd service for my Node.js app

SERVICE_FILE="/etc/systemd/system/authapi.service"

echo "Creating systemd service for Auth API..."

sudo tee $SERVICE_FILE > /dev/null <<EOF
[Unit]
Description=Auth API Service
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
User=ubuntu
Group=ubuntu
Environment=HOME=/home/ubuntu
WorkingDirectory=/home/ubuntu/api

# Optional env file (won’t fail if missing)
EnvironmentFile=/home/ubuntu/api/.env

# --- Start Application ---
ExecStart=/usr/bin/node node_modules/.bin/node src/app.js

# --- Restart Policy ---
Restart=always
RestartSec=5

# --- Logging ---
StandardOutput=append:/home/ubuntu/logs/access.log
StandardError=append:/home/ubuntu/logs/error.log

# --- Resource Limits (Recommended) ---
NoNewPrivileges=true
LimitNOFILE=50000

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl daemon-reload
sudo systemctl enable authapi
sudo systemctl restart authapi

echo "✅ systemd service 'authapi' created and started."
