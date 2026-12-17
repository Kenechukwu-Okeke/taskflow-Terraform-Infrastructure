output "ecr_repository_urls" {
  description = "ECR repository URLs by name"
  value       = { for name, repo in aws_ecr_repository.this : name => repo.repository_url }
}