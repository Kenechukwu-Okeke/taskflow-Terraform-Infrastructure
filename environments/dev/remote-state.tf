data "terraform_remote_state" "persistent" {
  backend = "s3"

  config = {
    bucket = "taskflow-terraform-state-692707725907-us-east-1"
    key    = "environments/dev-persistent/terraform.tfstate"
    region = "us-east-1"
  }
}