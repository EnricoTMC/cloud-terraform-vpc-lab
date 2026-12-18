variable "name_prefix" {
  description = "Prefixo padrão para nomear os recursos de rede."
  type        = string
}

variable "vpc_cidr" {
  description = "Bloco CIDR da VPC."
  type        = string
}

variable "availability_zones" {
  description = "Lista de zonas de disponibilidade."
  type        = list(string)
}

variable "public_subnet_cidrs" {
  description = "Lista de CIDRs para as sub-redes públicas."
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "Lista de CIDRs para as sub-redes privadas."
  type        = list(string)
}
