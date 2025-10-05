# Configuration for the S3 and DynamoDB remote state backend
# This is a critical DevOps practice (Goal 4) for state locking and CI/CD.
# NOTE: The S3 bucket and DynamoDB table must be created beforehand.
terraform {
  backend "s3" {
    bucket         = "vgl-challenge-terraform-state-bucket" # MUST BE A GLOBALLY UNIQUE NAME
    key            = "production/ecs-app.tfstate"
    region         = "eu-central-1"
    encrypt        = true
    dynamodb_table = "vgl-challenge-state-lock" # For state locking
  }
}