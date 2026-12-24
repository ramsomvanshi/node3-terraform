variable "aws_region" {

  description = "AWS Region"

  type = string

  default = "ap-southeast-2"
}

variable "instance_type" {

  description = "EC2 Instance Type"

  type = string

  default = "t3.micro"
}

variable "key_name" {

  description = "Existing AWS EC2 Key Pair"

  type = string
}

variable "ssh_allowed_cidr" {

  description = "Allowed SSH IP Address"

  type = string

  validation {
    condition = can(cidrnetmask(var.ssh_allowed_cidr))

    error_message = "Enter valid CIDR, such as YOUR_PUBLIC_IP/32."
  }
}