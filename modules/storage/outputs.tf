output "bucket_id" {
  description = "Nome/ID do bucket S3 criado."
  value       = aws_s3_bucket.backups.id
}

output "bucket_arn" {
  description = "ARN do bucket S3 criado."
  value       = aws_s3_bucket.backups.arn
}
