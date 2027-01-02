```bash
#!/bin/bash

# CartForge Jenkins Backup Script
# Project Owner: Vishal Kumar

set -e

BACKUP_DIR="/opt/jenkins-backup"
JENKINS_HOME="/var/lib/jenkins"
DATE=$(date +%Y-%m-%d_%H-%M-%S)

echo "Creating backup directory..."
sudo mkdir -p "$BACKUP_DIR"

echo "Creating Jenkins backup..."
sudo tar -czf "$BACKUP_DIR/jenkins-backup-$DATE.tar.gz" \
    --exclude="$JENKINS_HOME/workspace" \
    -C /var/lib jenkins

echo "Backup completed successfully!"

echo "Backup file:"
sudo ls -lh "$BACKUP_DIR/jenkins-backup-$DATE.tar.gz"
```
