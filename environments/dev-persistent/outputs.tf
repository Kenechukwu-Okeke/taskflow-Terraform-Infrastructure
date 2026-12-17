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


output "acm_certificate_arn" {
  description = "Issued wildcard certificate for *.kenedevops.online"
  value       = aws_acm_certificate_validation.wildcard.certificate_arn
}

output "acm_validation_records" {
  description = "DNS records to create at Namecheap to validate the certificate"
  value = [
    for option in aws_acm_certificate.wildcard.domain_validation_options : {
      name  = option.resource_record_name
      type  = option.resource_record_type
      value = option.resource_record_value
    }
  ]
}