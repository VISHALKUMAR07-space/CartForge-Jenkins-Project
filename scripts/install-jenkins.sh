```bash
#!/bin/bash

# CartForge Jenkins Project
# Project Owner: Vishal Kumar

set -e

echo "Updating Ubuntu packages..."
sudo apt update

echo "Installing Java 21 and required packages..."
sudo apt install -y fontconfig openjdk-21-jre wget

echo "Adding Jenkins LTS repository key..."
sudo mkdir -p /etc/apt/keyrings

sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc \
https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key

echo "Adding Jenkins LTS repository..."
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" \
| sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null

echo "Installing Jenkins..."
sudo apt update
sudo apt install -y jenkins

echo "Enabling Jenkins service..."
sudo systemctl enable jenkins

echo "Starting Jenkins service..."
sudo systemctl start jenkins

echo "Checking Jenkins status..."
sudo systemctl status jenkins --no-pager

echo "Jenkins installation completed successfully!"
```
