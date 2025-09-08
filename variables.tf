variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "ap-south-1"
}

variable "gcp_project_id" {
  description = "GCP Project ID"
  type        = string
  default     = "dulcet-hulling-469513-q6"
}

variable "gcp_region" {
  description = "GCP region to deploy resources"
  type        = string
  default     = "asia-south1"
}

variable "gcp_zone" {
  description = "GCP zone for resources"
  type        = string
  default     = "asia-south1-c"
}

variable "gcp_credentials_file" {
  description = "Path to the JSON file for GCP service account credentials"
  type        = string
  default     = "/mnt/c/Users/harsh/OneDrive/Desktop/ElevateLabs/dulcet-hulling-469513-q6-7287294437f4.json"
}

# AWS specific

variable "aws_vpc_id" {
  description = "AWS VPC ID"
  type        = string
}

variable "aws_subnet_id" {
  description = "AWS Subnet ID"
  type        = string
}

variable "aws_ami" {
  description = "AWS AMI ID"
  type        = string
  default     = "ami-0f918f7e67a3323f0"  # Ubuntu Server 24.04 LTS (HVM), SSD Volume Type (64-bit x86)
}

variable "aws_instance_type" {
  description = "AWS EC2 instance type"
  type        = string
  default     = "t2.micro"
}

# GCP specific

variable "gcp_machine_type" {
  description = "GCP machine type"
  type        = string
  default     = "e2-micro"
}

variable "gcp_image" {
  description = "GCP boot disk image"
  type        = string
  default     = "debian-cloud/debian-11"
}

variable "gcp_network" {
  description = "GCP network name"
  type        = string
  default     = "default"
}
