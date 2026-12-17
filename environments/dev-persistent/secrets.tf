locals {
  secrets = {
    "taskflow/backend"       = "MongoDB URI and JWT secret for the TaskFlow backend"
    "taskflow/grafana-admin" = "Grafana admin password"
    "taskflow/slack_webhook" = "Webhook for taskflow project"
  }
}

# Containers only. Values are set with `aws secretsmanager put-secret-value`
# so they never enter Terraform state.
resource "aws_secretsmanager_secret" "this" {
  for_each = local.secrets

  name        = each.key
  description = each.value

  lifecycle {
    prevent_destroy = true
  }
}