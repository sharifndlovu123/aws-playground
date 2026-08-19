# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_notification

terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "5.71.0"
    }
  }
}

provider "aws" {
  # Configuration options
}
