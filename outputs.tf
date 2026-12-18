output "vpc_id" {
  description = "ID da VPC provisionada."
  value       = module.network.vpc_id
}

output "public_subnet_ids" {
  description = "IDs das sub-redes públicas."
  value       = module.network.public_subnet_ids
}

output "private_subnet_ids" {
  description = "IDs das sub-redes privadas."
  value       = module.network.private_subnet_ids
}

output "security_group_ids" {
  description = "Mapa com os IDs dos Security Groups (web, admin e app privada)."
  value = {
    web         = module.security.web_sg_id
    admin       = module.security.admin_sg_id
    private_app = module.security.private_app_sg_id
  }
}

output "backup_bucket_arn" {
  description = "ARN do bucket S3 privado de backups."
  value       = module.storage.bucket_arn
}
