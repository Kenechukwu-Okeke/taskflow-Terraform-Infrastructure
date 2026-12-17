terraform {
  backend "s3" {
    bucket       = "taskflow-terraform-state-692707725907-us-east-1"
    key          = "environments/dev-persistent/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}