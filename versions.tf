terraform {
  required_version = "~> 1.16" # Always try to use the most up to date version of Terraform

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.72.0" # Always try to use the most up to date version of the AWS provider
    }
  }
}