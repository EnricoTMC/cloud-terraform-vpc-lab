variable "aws_region" {
  description = "Região AWS onde a infraestrutura será provisionada."
  type        = string
  default     = "sa-east-1"
}

variable "project_name" {
  description = "Nome base usado na padronização de recursos e tags."
  type        = string
  default     = "infra-vpc-lab"
}

variable "environment" {
  description = "Ambiente de execução (dev, staging ou prod)."
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "O ambiente deve ser 'dev', 'staging' ou 'prod'."
  }
}

variable "vpc_cidr" {
  description = "Bloco CIDR principal da VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "Zonas de disponibilidade usadas para distribuir as sub-redes."
  type        = list(string)
  default     = ["sa-east-1a", "sa-east-1b"]
}

variable "public_subnet_cidrs" {
  description = "Blocos CIDR das sub-redes públicas."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "Blocos CIDR das sub-redes privadas."
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "admin_cidr" {
  description = "Bloco CIDR autorizado para acesso administrativo (SSH). Nunca usar 0.0.0.0/0 em produção."
  type        = string
  default     = "203.0.113.10/32"
}

variable "backup_bucket_name" {
  description = "Nome globalmente único do bucket S3 privado para backups e artefatos."
  type        = string
  default     = "enrico-infra-vpc-lab-backups-dev"
}

variable "backup_retention_days" {
  description = "Dias para expiração automática de versões antigas no S3 (FinOps)."
  type        = number
  default     = 30
}
