resource "aws_vpc" "maineliasvpc" {
  cidr_block       = "10.10.0.0/16"
  instance_tenancy = "default"

  tags = {
    owner = var.owner
    name= "eliasvpc11"
  }
}