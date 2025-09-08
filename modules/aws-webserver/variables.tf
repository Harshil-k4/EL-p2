variable "vpc_id" {
  description = "VPC ID where the instance will be launched"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for the instance"
  type        = string
}

variable "ami" {
  description = "AMI ID for AWS EC2 instance"
  type        = string
  default     = "ami-0a887e401f7654935" # Example: Amazon Linux 2 in ap-south-1
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {
    Name = "Terraform-AWS-Webserver"
  }
}
