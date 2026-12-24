terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Default VPC

data "aws_vpc" "default" {
  default = true
}

# Default Subnets

data "aws_subnets" "default" {

  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

# Latest Amazon Linux 2023 AMI

data "aws_ami" "amazon_linux" {

  most_recent = true

  owners = ["amazon"]

  filter {
    name = "name"

    values = [
      "al2023-ami-2023.*-kernel-6.1-x86_64"
    ]
  }

  filter {
    name = "architecture"

    values = ["x86_64"]
  }

  filter {
    name = "virtualization-type"

    values = ["hvm"]
  }
}

# Security Group

resource "aws_security_group" "node3_sg" {

  name        = "node3-security-group"
  description = "Security group for Node3 application"

  vpc_id = data.aws_vpc.default.id

  # SSH

  ingress {
    description = "SSH Access"

    from_port = 22
    to_port   = 22
    protocol  = "tcp"

    cidr_blocks = ["0.0.0.0/0"]
  }

  # Node.js Application

  ingress {
    description = "Node.js Application"

    from_port = 3000
    to_port   = 3000
    protocol  = "tcp"

    cidr_blocks = ["0.0.0.0/0"]
  }

  # Outbound Traffic

  egress {
    from_port = 0
    to_port   = 0
    protocol  = "-1"

    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "node3-security-group"
  }
}

# EC2 Instance

resource "aws_instance" "node3" {

  ami = data.aws_ami.amazon_linux.id

  instance_type = var.instance_type

  key_name = var.key_name

  subnet_id = data.aws_subnets.default.ids[0]

  vpc_security_group_ids = [
    aws_security_group.node3_sg.id
  ]

  associate_public_ip_address = true

  root_block_device {
    volume_size = 10
    volume_type = "gp3"
    encrypted   = true
  }

  tags = {
    Name        = "node3-ec2"
    Environment = "production"
    Project     = "node3"
  }
}