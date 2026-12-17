data "aws_iam_policy_document" "eso_assume_role" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole", "sts:TagSession"]

    principals {
      type        = "Service"
      identifiers = ["pods.eks.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "eso" {
  name               = "taskflow-eso-secrets-reader"
  description        = "Pod Identity role for External Secrets Operator to read TaskFlow secrets"
  assume_role_policy = data.aws_iam_policy_document.eso_assume_role.json

  lifecycle {
    prevent_destroy = true
  }
}

data "aws_iam_policy_document" "eso_read_secrets" {
  statement {
    sid       = "ReadTaskflowSecrets"
    actions   = ["secretsmanager:GetSecretValue", "secretsmanager:DescribeSecret"]
    resources = [for secret in aws_secretsmanager_secret.this : secret.arn]
  }
}

resource "aws_iam_policy" "eso" {
  name        = "ESO-SecretsManager-ReadOnly"
  description = "Allows External Secrets Operator running on Amazon EKS to securely retrieve secret values for taskflow"
  policy      = data.aws_iam_policy_document.eso_read_secrets.json

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_iam_role_policy_attachments_exclusive" "eso" {
  role_name   = aws_iam_role.eso.name
  policy_arns = [aws_iam_policy.eso.arn]
}