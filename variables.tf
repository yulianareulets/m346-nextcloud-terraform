variable "aws_region" {
  type    = string
  default = "eu-central-1"
}

variable "ssh_key_name" {
  type = string
}

variable "db_name" {
  type    = string
  default = "nextcloud"
}

variable "db_user" {
  type    = string
  default = "nextcloud"
}

variable "web_instance_type" {
  type    = string
  default = "t3.micro"
}

variable "db_instance_type" {
  type    = string
  default = "t3.micro"
}
