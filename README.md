# AWS EC2 Automated Provisioner

A Terraform-based automation pipeline that deploys a secured Linux web server (Nginx) with zero manual intervention.

## 🚀 Overview
This project demonstrates **Infrastructure as Code (IaC)** and **Automated Provisioning**. It handles the entire lifecycle of a cloud instance—from generating cryptographic SSH keys to validating the final web service availability.

## 🛠 Tech Stack
* **Cloud:** AWS (EC2, VPC, Security Groups)
* **IaC:** Terraform
* **Scripting:** Bash (Deployment & Cleanup)
* **Web Server:** Nginx

## 🏗 Features
* **Key Generation:** Uses the `tls` provider to create SSH keys in-memory.
* **Automated Setup:** Employs `user_data` to install and configure software at boot.
* **Validation Pipeline:** The `deploy.sh` script automatically verifies the HTTP status code (200 OK) before finishing.
* **Clean Teardown:** `cleanup.sh` ensures all cloud and local resources are wiped to prevent cost leakage.

## 📖 How to Use
1. **Deploy:** Run `./deploy.sh`
2. **Access:** The script will output the Public IP and SSH command.
3. **Destroy:** Run `./cleanup.sh`

