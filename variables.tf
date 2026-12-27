variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "eu-central-1"
}

variable "ssh_key_name" {
  description = "Name of an existing EC2 key pair"
  type        = string
}

variable "ssh_allowed_cidr" {
  description = "IP range allowed to reach the web server over SSH, e.g. 203.0.113.10/32"
  type        = string
}

variable "db_name" {
  description = "Database name"
  type        = string
  default     = "nextcloud"
}

variable "db_user" {
  description = "Database user for Nextcloud"
  type        = string
  default     = "nextcloud"
}

variable "web_instance_type" {
  description = "Web server instance type"
  type        = string
  default     = "t3.micro"
}

variable "db_instance_type" {
  description = "Database server instance type"
  type        = string
  default     = "t3.micro"
}
