terraform {
  required_version = ">= 1.5.0"

  backend "s3" {
    bucket       = "devops-prod-terraform-db-rokaroka"
    key          = "eks/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
    encrypt      = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}