output "vpc_id" {
  description = "ID VPC yang dibuat"
  value       = module.networking.vpc_id
}

output "app_instance_private_ip" {
  description = "Private IP instance backend Employee Leave App"
  value       = module.compute.instance_private_ip
}

output "backup_bucket_name" {
  description = "Nama S3 bucket backup"
  value       = module.storage.bucket_name
}
