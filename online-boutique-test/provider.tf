terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0" # Latest version is 6.75.0
    }
  }
   backend "s3" {
    bucket       = "amazon-online-boutique" # Must already exist
    key          = "all-component-online-boutique"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true # Creates a temporary .tflock file during runs
  }
}

provider "aws" {
  region = "us-east-1" # e.g., Mumbai, or your preferred region
}