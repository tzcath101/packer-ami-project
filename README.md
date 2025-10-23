# Hardened Amazon Linux 2023 AMI with Packer

## Project Overview
This project creates a custom Amazon Linux 2023 AMI using HashiCorp Packer. The AMI is hardened according to CIS Level 1 benchmarks and includes an Apache HTTP server with a custom index page.

**CIS Benchmarks Implemented:**
- /tmp partition hardening (nodev, nosuid, noexec)
- SSH hardening (disable root login, protocol 2, no empty passwords)
- Password policies (expiration, complexity)
- System auditing (auditd and rules for sensitive files)
- Network security parameters (disable IPv6, TCP SYN cookies, disable ICMP redirects)
## Prerequisites
- AWS Account with permissions to create AMIs, EC2 instances, security groups, and snapshots
- Packer (version 1.9+)
- AWS CLI configured with credentials
- Linux environment (Ubuntu recommended)
- Basic knowledge of bash scripting
## Usage Instructions

### Validate Packer Template
Run:
```bash
packer validate template.pkr.hcl
packer build template.pkr.hcl
ssh ec2-user@<instance-public-ip>
curl http://<instance-public-ip>
---

## **Step 5: Verification Steps**

```markdown
## Verification Steps

### CIS Benchmarks
- Check SSH settings: `grep -E "PermitRootLogin|Protocol|PermitEmptyPasswords" /etc/ssh/sshd_config`
- Check password policies: `grep -E "PASS_MAX_DAYS|PASS_MIN_DAYS" /etc/login.defs`
- Verify auditd is running: `sudo systemctl status auditd`
- Check /tmp mount options: `mount | grep /tmp`

### Web Server
- Open browser or use curl to access `http://<instance-public-ip>`
- Ensure the custom index.html displays your name, AMI date, and CIS benchmarks

### Security Groups
- Ensure port 22 (SSH) is open for your IP
- Ensure port 80 (HTTP) is open for testing the web page
## Cleanup Instructions

### Deregister the AMI
``bash
aws ec2 deregister-image --image-id <ami-id>
aws ec2 describe-snapshots --filters "Name=description,Values=*<ami-id>*"
aws ec2 delete-snapshot --snapshot-id <snapshot-id>
---

## **Step 7: Save and exit README.md**

- In Nano: `CTRL + O` → `Enter` → `CTRL + X`  

