provider "aws" {
  region = "us-east-1"
}

# 1. Generate an SSH Key locally on your tablet for access
resource "tls_private_key" "tablet_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "generated_key" {
  key_name   = "tablet-ssh-key"
  public_key = tls_private_key.tablet_key.public_key_openssh
}

# 2. The Server
resource "aws_instance" "web_server" {
  ami           = "ami-0c7217cdde317cfec" # Amazon Linux 2023
  instance_type = "t2.micro"
  key_name      = aws_key_pair.generated_key.key_name

  # Provisioner: This runs ON YOUR TABLET after the server is up
  provisioner "local-exec" {
    command = "echo 'Server ${self.public_ip} is live!' > server_info.txt"
  }

  # Provisioner: This runs INSIDE THE SERVER (Remote-Exec)
  # It installs Nginx and starts it
  user_data = <<-EOF
              #!/bin/bash
              dnf update -y
              dnf install -y nginx
              systemctl start nginx
              systemctl enable nginx
              echo "<h1>Provisioned by Gemini & Tablet</h1>" > /usr/share/nginx/html/index.html
              EOF

  tags = { Name = "Terraform-Automated-Server" }
}

