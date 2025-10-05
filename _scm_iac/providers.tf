provider "aws" {
  region = var.region
}

# Data source to fetch available Availability Zones for resilience
data "aws_availability_zones" "available" {
  state = "available"
}