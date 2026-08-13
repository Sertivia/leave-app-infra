variable "environment" {
  description = "Nama environment"
  type        = string
}

variable "bucket_name" {
  description = "Nama S3 bucket (harus unik secara global)"
  type        = string
}
