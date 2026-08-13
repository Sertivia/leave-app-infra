variable "environment" {
  description = "Nama environment"
  type        = string
}

variable "vpc_id" {
  description = "ID VPC"
  type        = string
}

variable "subnet_id" {
  description = "ID subnet tempat instance dijalankan"
  type        = string
}

variable "security_group_id" {
  description = "ID security group untuk instance"
  type        = string
}

variable "instance_type" {
  description = "Tipe instance EC2"
  type        = string
}

variable "backup_bucket_arn" {
  description = "ARN S3 bucket backup, dipakai untuk membatasi IAM policy"
  type        = string
}
