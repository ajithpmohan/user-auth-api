#!/bin/bash

# Test and reload authapp systemd service
sudo systemctl daemon-reload
sudo systemctl enable authapi
sudo systemctl restart authapi

echo "✅ systemd service 'authapi' created and started."


# Test and reload NGINX
sudo nginx -t
sudo systemctl restart nginx

echo "✅ NGINX reverse proxy configured."
