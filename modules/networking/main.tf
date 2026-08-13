resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "leave-app-vpc-${var.environment}"
  }
}

resource "aws_subnet" "private" {
  vpc_id                   = aws_vpc.main.id
  cidr_block               = cidrsubnet(var.vpc_cidr, 8, 1)
  map_public_ip_on_launch  = false

  tags = {
    Name = "leave-app-private-subnet-${var.environment}"
  }
}

# Security Group untuk backend aplikasi.
# Hanya membuka port SSH & app dari CIDR yang eksplisit diizinkan (bukan 0.0.0.0/0).
resource "aws_security_group" "app" {
  name        = "leave-app-sg-${var.environment}"
  description = "Security group untuk backend Employee Leave App"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "SSH dari jaringan internal/VPN yang diizinkan"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = var.allowed_ssh_cidrs
  }

  ingress {
    description = "Akses REST API Employee Leave App"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = var.allowed_app_cidrs
  }

  egress {
    description = "Izinkan seluruh outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "leave-app-sg-${var.environment}"
  }
}
