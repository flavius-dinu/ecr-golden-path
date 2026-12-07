output "bucket_name" {
  value = aws_s3_bucket.artifacts.bucket
}

output "ecr_repository_url" {
  value = aws_ecr_repository.this.repository_url
}

output "workload_role_arn" {
  value = aws_iam_role.workload.arn
}
