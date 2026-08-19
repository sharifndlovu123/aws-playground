terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

resource "aws_s3_bucket" "default" {
bucket = "my-tf-test-bucket-trial"

  tags = {
    Name = "My bucket"
    Environment = "Dev"
  }
}

# create object
resource "aws_s3_object" "object" {

  bucket = "my-tf-test-bucket-trial"
  key = "new_object_key"
  source = "myfile.txt"

    # used to inform terra form of the change
  etag = filemd5("new_object_key")

}

