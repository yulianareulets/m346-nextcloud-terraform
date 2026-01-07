variable "aws_region" {
  type    = string
  default = "eu-central-1"
}

variable "ami_id" {
  type        = string
  description = "ami-0e872aee57663ae2d"
}

variable "ssh_key_name" {
  type        = string
  description = "AWS SSH Keypair Name"
}

variable "web_instance_type" {
  type    = string
  default = "t3.small"
}

variable "db_instance_type" {
  type    = string
  default = "t3.small"
}

variable "db_name" {
  type    = string
  default = "nextcloud"
}

variable "db_user" {
  type    = string
  default = "nextclouduser"
}
