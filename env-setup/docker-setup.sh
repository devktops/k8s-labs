#!/bin/bash

# 1. Update and install dependencies
sudo apt-get update
sudo apt-get install -y ca-certificates curl gnupg

# 2. Add Docker's official GPG key
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg

# 3. Add the repository to Apt sources
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# 4. Install Docker packages
sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# 5. Post-installation: Manage Docker as a non-root user
# Create the docker group if it doesn't exist
sudo groupadd -f docker

# Add the CURRENT user to the docker group
sudo usermod -aG docker $USER

echo "-------------------------------------------------------"
echo "Installation complete!"
echo "User '$USER' has been added to the 'docker' group."
echo ""
echo "CRITICAL STEP: To apply these changes without logging out,"
echo "run the following command in your terminal now:"
echo "  newgrp docker"
echo "-------------------------------------------------------"