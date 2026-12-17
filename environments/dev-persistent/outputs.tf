output "ecr_repository_urls" {
  description = "ECR repository URLs by name"
  value       = { for name, repo in aws_ecr_repository.this : name => repo.repository_url }
}

output "eso_role_arn" {
  description = "IAM role External Secrets assumes through Pod Identity"
  value       = aws_iam_role.eso.arn
}

output "github_actions_role_arn" {
  description = "IAM role GitHub Actions assumes (value for the AWS_ROLE_ARN secret)"
  value       = aws_iam_role.github_actions.arn
}

output "secret_arns" {
  description = "Secrets Manager ARNs by name"
  value       = { for name, secret in aws_secretsmanager_secret.this : name => secret.arn }
}