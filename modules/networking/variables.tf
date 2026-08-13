variable "environment" {
  description = "Nama environment"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block untuk VPC"
  type        = string
}

variable "allowed_ssh_cidrs" {
  description = "Daftar CIDR yang diizinkan mengakses SSH"
  type        = list(string)
}

variable "allowed_app_cidrs" {
  description = "Daftar CIDR yang diizinkan mengakses port aplikasi"
  type        = list(string)
}
