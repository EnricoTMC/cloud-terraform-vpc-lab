variable "bucket_name" {
  description = "Nome único do bucket S3 privado."
  type        = string
}

variable "retention_days" {
  description = "Dias para expiração de versões antigas no S3."
  type        = number
  default     = 30
}
