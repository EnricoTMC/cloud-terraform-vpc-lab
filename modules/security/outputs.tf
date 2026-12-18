output "web_sg_id" {
  description = "ID do Security Group da camada web."
  value       = aws_security_group.web.id
}

output "admin_sg_id" {
  description = "ID do Security Group de administração (SSH restrito)."
  value       = aws_security_group.admin.id
}

output "private_app_sg_id" {
  description = "ID do Security Group da camada de aplicação privada."
  value       = aws_security_group.private_app.id
}
