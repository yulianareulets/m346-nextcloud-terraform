terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Default VPC verwenden
data "aws_vpc" "default" {
  default = true
}

data "aws_subnet_ids" "default" {
  vpc_id = data.aws_vpc.default.id
}

# Security Group für Webserver
resource "aws_security_group" "web_sg" {
  name        = "nextcloud-web-sg"
  description = "Allow HTTP + SSH"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Security Group für DB-Server
resource "aws_security_group" "db_sg" {
  name        = "nextcloud-db-sg"
  description = "Allow MySQL only from Webserver"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.web_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Passwort generieren
resource "random_password" "db_password" {
  length  = 16
  special = true
}

# DB-Server (Ubuntu)
resource "aws_instance" "db" {
  ami                    = var.ami_id
  instance_type          = var.db_instance_type
  subnet_id              = element(data.aws_subnet_ids.default.ids, 0)
  vpc_security_group_ids = [aws_security_group.db_sg.id]
  key_name               = var.ssh_key_name

  user_data = templatefile("${path.module}/cloud-init/db-cloud-init.yaml", {
    db_name     = var.db_name
    db_user     = var.db_user
    db_password = random_password.db_password.result
  })

  tags = {
    Name = "nextcloud-db"
  }
}

# Webserver (Ubuntu)
resource "aws_instance" "web" {
  ami                    = var.ami_id
  instance_type          = var.web_instance_type
  subnet_id              = element(data.aws_subnet_ids.default.ids, 0)
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  key_name               = var.ssh_key_name

  user_data = templatefile("${path.module}/cloud-init/web-cloud-init.yaml", {
    db_host     = aws_instance.db.private_ip
    db_name     = var.db_name
    db_user     = var.db_user
    db_password = random_password.db_password.result
  })

  tags = {
    Name = "nextcloud-web"
  }
}
