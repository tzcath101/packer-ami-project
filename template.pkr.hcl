
source "amazon-ebs" "amazon_linux" {
  ami_name      = "amazon-linux-2023-hardened-{{timestamp}}"
  instance_type = "t3.micro"
  region        = "us-east-2"
  source_ami_filter {
    filters = {
      "name" = "amzn2023-ami*"
      "owner-alias" = "amazon"
      "state" = "available"
    }
    most_recent = true
  }
  ssh_username = "ec2-user"
}
build {
  name    = "amazon-linux-2023-hardened-build"
  sources = ["source.amazon-ebs.amazon_linux"]

  # Tags to identify your AMI in AWS
  tags = {
    Name        = "Hardened Amazon Linux 2023"
    Environment = "Test"
    Project     = "CIS-Hardening"
  }

  # Provisioners: scripts to run during the build
  provisioner "shell" {
    script = "scripts/cis-hardening.sh"
  }

  provisioner "shell" {
    script = "scripts/httpd-setup.sh"
  }
}
