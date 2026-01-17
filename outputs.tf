output "public_ip" {
  value = aws_instance.web_server.public_ip
}

resource "local_file" "ssh_key" {
  filename        = "${path.module}/tablet_key.pem"
  content         = tls_private_key.tablet_key.private_key_pem
  file_permission = "0400"
}

