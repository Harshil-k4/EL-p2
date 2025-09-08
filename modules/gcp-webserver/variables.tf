variable "instance_name" {
  description = "Name of the GCP instance"
  type        = string
  default     = "terraform-gcp-webserver"
}

variable "machine_type" {
  description = "GCP machine type"
  type        = string
  default     = "e2-micro"
}

variable "zone" {
  description = "GCP zone"
  type        = string
  default     = "asia-south1-c"
}

variable "image" {
  description = "Boot disk image"
  type        = string
  default     = "debian-cloud/debian-11"
}

variable "network" {
  description = "GCP network name"
  type        = string
  default     = "default"
}

variable "labels" {
  description = "Labels to assign to resources"
  type        = map(string)
  default = {
    env = "dev"
  }
}
