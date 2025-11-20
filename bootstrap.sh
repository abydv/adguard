#!/bin/bash

# 1. Fix Port 53 Conflict (systemd-resolved)
# Ubuntu 24.04 listens on port 53 by default. We must free it for AdGuard Home.
echo "Configuring systemd-resolved to release port 53..."
mkdir -p /etc/systemd/resolved.conf.d

# Create a drop-in config to disable the stub listener
cat <<EOF > /etc/systemd/resolved.conf.d/adguardhome.conf
[Resolve]
DNS=127.0.0.1
DNSStubListener=no
EOF

# Update the symlink for /etc/resolv.conf to use the actual upstream servers
mv /etc/resolv.conf /etc/resolv.conf.backup
ln -s /run/systemd/resolve/resolv.conf /etc/resolv.conf

# Restart systemd-resolved to apply changes
systemctl restart systemd-resolved

# 2. Install Dependencies
echo "Updating apt and installing dependencies..."
apt-get update > /dev/null
apt-get install -y curl tar > /dev/null

# 3. Install AdGuard Home
echo "Downloading and installing AdGuard Home..."
cd /opt

# Download the latest stable release
curl -s -S -L https://raw.githubusercontent.com/AdguardTeam/AdGuardHome/master/scripts/install.sh | sh -s -- -v

# 4. Start the Service
# The install script usually starts it, but we ensure it's enabled and running
/opt/AdGuardHome/AdGuardHome -s install || true # Ignore if already installed
/opt/AdGuardHome/AdGuardHome -s start || true   # Ignore if already running

echo "--------------------------------------------------"
echo "Setup Complete!"
echo "AdGuard Home is running."
echo "Access the setup wizard at: http://192.168.26.254:3000"
echo "--------------------------------------------------"