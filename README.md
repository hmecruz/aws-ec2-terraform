# Terraform AWS EC2 Instance

This project provisions a minimal EC2 instance on AWS using Terraform.

It includes:
- A security group that allows SSH (port 22) and HTTPS (port 443)
- A generated SSH key pair using the `tls` provider
- A `t3.micro` EC2 instance running Amazon Linux 2023
- Output of the instance public IP and the private key

---

## ✅ Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads)
- An AWS account with programmatic access

---

## 🔐 Environment Setup

Create a `.env` file in your project directory with the following:

```bash
export AWS_ACCESS_KEY_ID="your-access-key"
export AWS_SECRET_ACCESS_KEY="your-secret-key"
export AWS_DEFAULT_REGION="eu-west-3"
```

Then run:

```bash
source .env
```

---

## 🚀 Deploy Infrastructure

1. Initialize Terraform:

   ```bash
   terraform init
   ```

2. Apply the plan:

   ```bash
   terraform apply
   ```

   Confirm with `yes` when prompted.

---

## 🔑 Connect via SSH

1. Export the private key:

   ```bash
   terraform output -raw private_key_pem > ec2_instance.pem
   chmod 400 ec2_instance.pem
   ```

2. Find the instance public IP:

   ```bash
   terraform output instance_public_ip
   ```

3. Connect:

   ```bash
   ssh -i ec2_instance.pem ec2-user@<public-ip>
   ```

---

## 📂 Terraform Files

- `main.tf`: EC2 instance and security group definition
- `key_pair.tf`: SSH key pair creation
- `outputs.tf`: Useful output values (e.g., IP address, private key)

---

## 🧹 Cleanup

To destroy all resources:

```bash
terraform destroy
```

---

