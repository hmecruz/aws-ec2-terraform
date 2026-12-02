# EC2 Instance with Terraform

Terraform configuration for one small EC2 instance on AWS, reachable over SSH, with a key pair generated at apply
time.

![Terraform](https://img.shields.io/badge/Terraform-844FBA?logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-EC2-FF9900)
![Amazon Linux](https://img.shields.io/badge/Amazon%20Linux-232F3E)

## About

A minimal, repeatable setup for a personal server in the cloud: one command creates it, one command removes it.
Region `eu-west-3` (Paris). Personal project, 2025.

## How it works

```mermaid
flowchart LR
    K[tls_private_key] --> P[aws_key_pair]
    P --> I[aws_instance]
    G[aws_security_group] --> I
```

| Resource | Configuration |
|---|---|
| `aws_instance` | `t3.micro`, the Amazon Linux AMI set in `main.tf`, a public IP and a 10 GiB gp3 root volume; CPU credits set to `unlimited` |
| `aws_security_group` | inbound SSH (22) and HTTPS (443) from a single IP address; all outbound traffic allowed |
| `tls_private_key`, `aws_key_pair` | a new 4096-bit RSA key, registered in AWS as `terraform-generated-key` |

The private key is exported as the sensitive output `private_key_pem`.

> [!NOTE]
> With `cpu_credits = "unlimited"`, a busy t3 instance can bill for extra CPU credits.

## Getting started

### Prerequisites

- Terraform and an AWS account with programmatic access

### Run

1. In `main.tf`, set the security group's VPC id and the `/32` address in its two inbound rules to your own.
2. Export your credentials (keep them in a `.env` file, which git ignores):

   ```bash
   export AWS_ACCESS_KEY_ID="..."
   export AWS_SECRET_ACCESS_KEY="..."
   ```

3. Create the instance and connect:

   ```bash
   terraform init
   terraform apply
   terraform output -raw private_key_pem > ec2_instance.pem
   chmod 400 ec2_instance.pem
   ssh -i ec2_instance.pem ec2-user@<public IP>     # the IP is shown in the EC2 console
   ```

4. Remove everything when you're done: `terraform destroy`.

The key file, the Terraform state and `.env` are all in `.gitignore`.
