provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      Project     = "TaskFlow"
      Environment = "dev"
      Layer       = "platform"
      ManagedBy   = "Terraform"
    }
  }
}

data "terraform_remote_state" "dev" {
  backend = "s3"

  config = {
    bucket = "taskflow-terraform-state-692707725907-us-east-1"
    key    = "environments/dev/terraform.tfstate"
    region = "us-east-1"
  }
}

locals {
  cluster_name     = data.terraform_remote_state.dev.outputs.eks_cluster_name
  cluster_endpoint = data.terraform_remote_state.dev.outputs.eks_cluster_endpoint
  cluster_ca       = data.terraform_remote_state.dev.outputs.eks_cluster_certificate_authority
  vpc_id           = data.terraform_remote_state.dev.outputs.vpc_id
}

provider "helm" {
  kubernetes = {
    host                   = local.cluster_endpoint
    cluster_ca_certificate = base64decode(local.cluster_ca)

    exec = {
      api_version = "client.authentication.k8s.io/v1beta1"
      command     = "aws"
      args        = ["eks", "get-token", "--cluster-name", local.cluster_name, "--region", "us-east-1"]
    }
  }
}