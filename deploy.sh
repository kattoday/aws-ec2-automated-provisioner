#!/bin/bash

echo "🚀 Starting Tablet-to-Cloud Pipeline..."

# Initialize and format
terraform init
terraform fmt

# Run the deployment
terraform apply -auto-approve

# Get the IP and show success
IP=$(terraform output -raw public_ip)
echo "✅ Server is ready at: http://$IP"
echo "🔑 SSH command: ssh -i tablet_key.pem ec2-user@$IP"

