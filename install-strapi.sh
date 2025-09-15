#!/bin/bash
set -e

# 1. Update and install prerequisites
apt-get update -y
apt-get install -y curl docker.io docker-compose git unzip

# 2. Enable and start Docker
systemctl enable docker
systemctl start docker

# 3. Add ubuntu user to docker group so non-root can run docker
usermod -aG docker ubuntu || true


# 4. Create docker-compose.yml to run Strapi
cat > /home/ubuntu/docker-compose.yml <<'EOF'
version: '3.8'
services:
  strapi:
    image: strapi/strapi:latest
    container_name: strapi
    restart: unless-stopped
    volumes:
      - strapi_data:/srv/app
    environment:
      - NODE_ENV=production
    ports:
      - "1337:1337"
volumes:
  strapi_data:
EOF

# 5. Ensure ownership and run docker-compose as ubuntu
chown -R ubuntu:ubuntu /home/ubuntu

# Move to ubuntu home and start as ubuntu user
cd /home/ubuntu
sudo -u ubuntu docker-compose up -d
echo "✅ Strapi container launching on port 1337"
