resource "aws_s3_bucket" "my-s3-bucket" {
    #  not required
  bucket = "my-tf-test-bucket-trial"

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}

