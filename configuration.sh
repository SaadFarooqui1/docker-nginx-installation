#!/bin/bash
set -e

echo "🚀 Installing Docker + Nginx on the same machine..."

# --- Update system ---
echo "Updating system packages..."
sudo apt update -y && sudo apt upgrade -y

# --- Install Docker ---
echo "Installing Docker..."
sudo apt install -y apt-transport-https ca-certificates curl software-properties-common gnupg-agent

# Add Docker GPG key and repo
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo apt-key add -
sudo add-apt-repository "deb [arch=amd64] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable"

# Install Docker
sudo apt update -y
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin

# Enable Docker service
sudo systemctl enable docker
sudo systemctl start docker
sudo usermod -aG docker $USER
echo "✅ Docker installed. Logout/login for group changes."

# --- Install Nginx (host machine, not in Docker) ---
echo "Installing Nginx..."
sudo apt install -y nginx

# Enable and start Nginx service
sudo systemctl enable nginx
sudo systemctl start nginx

# Check status
echo "✅ Nginx installed and running on host machine"
sudo systemctl status nginx | grep Active

echo "🎉 Setup complete! Docker is ready, and Nginx is running on the host machine on port 80."
