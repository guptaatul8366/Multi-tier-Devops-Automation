#!/bin/bash

echo "Node VM provisioning script started."

# Update package lists
apt-get update -y

# Install Required Packages
apt-get install -y \
ca-certificates \
curl \
gnupg \
lsb-release \

# Install Docker
apt-get install -y docker.io

# Enable and start Docker service
systemctl start docker
systemctl enable docker

# Add vagrant user to docker group
usermod -aG docker vagrant

# Install Docker Compose
curl -L  https://github.com/docker/compose/releases/download/v2.25.0/docker-compose-linux-x86_64 \
  -o /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose

# verify installation
docker --version
docker-compose --version

echo "Node VM provisioning script completed."

echo "===== DOCKER BUILD UP PROVISIONING STARTED ====="
#!/bin/bash

echo "===== AUTO DEPLOY STARTED ====="

cd /vagrant/docker || exit 1

docker-compose up -d --build

echo "===== AUTO DEPLOY COMPLETED ====="
echo "===== DOCKER BUILD UP PROVISIONING COMPLETED ====="