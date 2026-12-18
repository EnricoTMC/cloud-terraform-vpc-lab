variable "name_prefix" {
  description = "Prefixo padrão para nomear os Security Groups."
  type        = string
}

variable "vpc_id" {
  description = "ID da VPC onde os Security Groups serão criados."
  type        = string
}

variable "admin_cidr" {
  description = "CIDR administrativo autorizado para SSH (porta 22)."
  type        = string
}
