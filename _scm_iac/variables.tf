# General Project Variables
variable "project_name" {
  description = "A unique name for the project, used to prefix resources."
  type        = string
  default     = "vgl-challenge"
}

variable "region" {
  description = "AWS region to deploy resources into."
  type        = string
  default     = "eu-central-1"
}

# Network Variables
variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

# Image Tags (Passed in via CI/CD pipeline)
variable "backend_image_tag" {
  description = "Full ECR path and SHA tag for the backend Docker image."
  type        = string
}

variable "frontend_image_tag" {
  description = "Full ECR path and SHA tag for the frontend Docker image."
  type        = string
}

# Database Variables
variable "db_instance_class" {
  description = "RDS instance size. (FinOps consideration)"
  type        = string
  default     = "db.t3.medium"
}