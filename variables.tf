variable "aws_region" {
  description = "AWS region tempat infrastruktur di-deploy"
  type        = string
  default     = "ap-southeast-1"
}

variable "environment" {
  description = "Nama environment (dev, staging, production)"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "CIDR block untuk VPC"
  type        = string
  default     = "10.20.0.0/16"
}

variable "allowed_ssh_cidrs" {
  description = "Daftar CIDR yang diizinkan mengakses SSH (port 22). JANGAN gunakan 0.0.0.0/0."
  type        = list(string)
  default     = ["10.20.0.0/16"] # contoh: batasi ke VPN kantor / bastion host
}

variable "allowed_app_cidrs" {
  description = "Daftar CIDR yang diizinkan mengakses port aplikasi (8080)"
  type        = list(string)
  default     = ["10.20.0.0/16"]
}

variable "backup_bucket_name" {
  description = "Nama S3 bucket untuk backup data pengajuan cuti (harus unik secara global)"
  type        = string
  default     = "pt-teknologi-maju-leave-app-backup"
}

variable "instance_type" {
  description = "Tipe instance EC2 untuk backend Employee Leave App"
  type        = string
  default     = "t3.small"
}
