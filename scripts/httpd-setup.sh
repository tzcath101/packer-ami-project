#!/bin/bash
set -e   # Exit if any command fails

LOG_FILE="/var/log/httpd-setup.log"

log_message() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | sudo tee -a "$LOG_FILE"
}

log_message "========================================="
log_message "Starting HTTPD Setup"
log_message "========================================="
log_message "Installing Apache HTTP server"

sudo dnf install -y httpd

log_message "✓ Apache installed"
log_message "Creating custom index.html"

AMI_DATE=$(date '+%Y-%m-%d')
TEAM_NAME="Your Name or Team Name"

sudo bash -c "cat > /var/www/html/index.html <<EOF
<html>
  <head><title>Welcome</title></head>
  <body>
    <h1>Welcome to my Hardened AMI!</h1>
    <p>Team/Name: $TEAM_NAME</p>
    <p>AMI Creation Date: $AMI_DATE</p>
    <p>CIS Benchmarks Implemented:</p>
    <ul>
      <li>/tmp partition hardening</li>
      <li>SSH hardening</li>
      <li>Password policies</li>
      <li>Audit rules</li>
      <li>Network security parameters</li>
    </ul>
  </body>
</html>
EOF"
log_message "Enabling Apache to start on boot"

sudo systemctl enable httpd
sudo systemctl start httpd

log_message "✓ Apache started and enabled on boot"
log_message "Configuring basic Apache security settings"

sudo bash -c 'cat >> /etc/httpd/conf.d/security.conf <<EOF
ServerTokens Prod
ServerSignature Off
EOF'

sudo systemctl restart httpd

log_message "✓ Apache security settings applied"
log_message "========================================="
log_message "HTTPD Setup Completed Successfully"
log_message "========================================="

echo "HTTPD setup completed. Check $LOG_FILE for details."
