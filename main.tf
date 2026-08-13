terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Disarankan: gunakan remote backend (S3 + DynamoDB lock) untuk penggunaan tim.
  # backend "s3" {
  #   bucket         = "pt-teknologi-maju-tfstate"
  #   key            = "leave-app/terraform.tfstate"
  #   region         = "ap-southeast-1"
  #   dynamodb_table = "terraform-locks"
  #   encrypt        = true
  # }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "employee-leave-app"
      Environment = var.environment
      ManagedBy   = "terraform"
      Owner       = "pt-teknologi-maju"
    }
  }
}

module "networking" {
  source = "./modules/networking"

  environment        = var.environment
  vpc_cidr           = var.vpc_cidr
  allowed_ssh_cidrs  = var.allowed_ssh_cidrs
  allowed_app_cidrs  = var.allowed_app_cidrs
}

module "storage" {
  source = "./modules/storage"

  environment = var.environment
  bucket_name = var.backup_bucket_name
}

module "compute" {
  source = "./modules/compute"

  environment       = var.environment
  vpc_id            = module.networking.vpc_id
  subnet_id         = module.networking.private_subnet_id
  security_group_id = module.networking.app_security_group_id
  instance_type     = var.instance_type
  backup_bucket_arn = module.storage.bucket_arn
}
