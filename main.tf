provider "aws" {
  region     = "eu-west-3"
}

resource "aws_security_group" "ec2-terraform-security-groups" {
  name        = "ec2-terraform"
  vpc_id      = "vpc-0002b89b481c174ac"

  ingress {
    description = "Allow SSH from specific IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["89.155.215.94/32"]
  }

  ingress {
    description = "Allow HTTPS from anywhere"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["89.155.215.94/32"]
  }

  egress {
    description = "Allow all outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "TerraformSecurityGroup"
  }
}

resource "aws_instance" "ec2-terraform-instance" {
  ami           = "ami-050145580e30db1b3" # AWS Linux 2 AMI in eu-west-3
  instance_type = "t3.micro"
  key_name      = aws_key_pair.generated_key.key_name

  vpc_security_group_ids      = [aws_security_group.ec2-terraform-security-groups.id]
  associate_public_ip_address = true

  tags = {
    Name = "terraform-instance"
  }

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 10 # Size in GiB
    delete_on_termination = true
    encrypted             = false
    iops                  = 3000 # Input/Output Operations Per Second - default is 3000 for gp3
    throughput            = 125  # Throughput in MiB/s - default is 125
  }

  credit_specification {
    cpu_credits = "unlimited"
  }

}