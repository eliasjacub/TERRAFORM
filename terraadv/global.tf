provider "aws" {
  region = var.region
}

variable "region" {
  default = "us-east-2"
}


variable "ami" {
  default = "ami-04feae287ec8b0244"
  
}
variable "vm_name" {
  default = "vm-elias"
}

variable "admin_username" {
  default = "admin-user"
}

variable "vm_size" {
  default = "t4g.micro"
}