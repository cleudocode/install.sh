#!/bin/bash
echo "| Starting Easypanel Installation"
curl -sSL https://get.easypanel.io | sh

echo "| Downloading initialization script"
curl -o init-easypanel.sh https://raw.githubusercontent.com/cleudocode/install.sh/main/init-easypanel.sh
chmod +x init-easypanel.sh
sudo ./init-easypanel.sh
