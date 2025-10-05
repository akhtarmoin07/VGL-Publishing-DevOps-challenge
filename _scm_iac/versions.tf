terraform {
  # Define minimum required Terraform version
  required_version = ">= 1.0.0"

  # Define required provider and version constraints
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}