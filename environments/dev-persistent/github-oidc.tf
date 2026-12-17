locals {
  # GitHub's immutable-ID subject format, confirmed from CloudTrail.
  github_repo_subject = "repo:Kenechukwu-Okeke@146447026/taskflow@1477101939"
}

# --------------------------------------------------
# OIDC provider (account-wide: only one per URL)
# --------------------------------------------------

resource "aws_iam_openid_connect_provider" "github" {
  url            = "https://token.actions.githubusercontent.com"
  client_id_list = ["sts.amazonaws.com"]

  lifecycle {
    prevent_destroy = true
  }
}

# --------------------------------------------------
# CI role: who may assume it
# --------------------------------------------------

data "aws_iam_policy_document" "github_actions_assume_role" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRoleWithWebIdentity"]

    principals {
      type        = "Federated"
      identifiers = [aws_iam_openid_connect_provider.github.arn]
    }

    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values   = ["sts.amazonaws.com"]
    }

    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:sub"
      values = [
        "${local.github_repo_subject}:ref:refs/heads/main",
        "${local.github_repo_subject}:ref:refs/heads/devops",
      ]
    }
  }
}

resource "aws_iam_role" "github_actions" {
  name                 = "Taskflow-aws-user"
  description          = "Assumed by GitHub Actions (OIDC) to push TaskFlow images to ECR"
  assume_role_policy   = data.aws_iam_policy_document.github_actions_assume_role.json
  max_session_duration = 3600

  lifecycle {
    prevent_destroy = true
  }
}

# --------------------------------------------------
# CI role: what it may do
# --------------------------------------------------

data "aws_iam_policy_document" "ecr_push" {
  statement {
    sid       = "GetRegistryToken"
    actions   = ["ecr:GetAuthorizationToken"]
    resources = ["*"]
  }

  statement {
    sid = "PushTaskflowImages"
    actions = [
      "ecr:BatchCheckLayerAvailability",
      "ecr:InitiateLayerUpload",
      "ecr:UploadLayerPart",
      "ecr:CompleteLayerUpload",
      "ecr:PutImage",
    ]
    resources = [for repo in aws_ecr_repository.this : repo.arn]
  }
}

resource "aws_iam_role_policy" "ecr_push" {
  name   = "ecr-push"
  role   = aws_iam_role.github_actions.id
  policy = data.aws_iam_policy_document.ecr_push.json
}

# Exclusive: detaches any managed policy not listed here.
# An empty list is what removes AdministratorAccess.
resource "aws_iam_role_policy_attachments_exclusive" "github_actions" {
  role_name   = aws_iam_role.github_actions.name
  policy_arns = []
}