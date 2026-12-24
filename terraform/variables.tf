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

