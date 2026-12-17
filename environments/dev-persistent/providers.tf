provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      Project     = "TaskFlow"
      Environment = "dev"
      Layer       = "persistent"
      ManagedBy   = "Terraform"
    }
  }
}