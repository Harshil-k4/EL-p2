module "aws_webserver" {
  source        = "./modules/aws-webserver"
  
  vpc_id        = var.aws_vpc_id
  subnet_id     = var.aws_subnet_id
  ami           = var.aws_ami
  instance_type = var.aws_instance_type
  tags          = {
    Name = "Terraform-AWS-Webserver"
    Env  = "dev"
  }
}

module "gcp_webserver" {
  source        = "./modules/gcp-webserver"
  
  instance_name = "terraform-gcp-webserver"
  machine_type  = var.gcp_machine_type
  zone          = var.gcp_zone
  image         = var.gcp_image
  network       = var.gcp_network
  labels        = {
    env = "dev"
  }
}
