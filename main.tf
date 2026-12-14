resource "aws_s3_bucket" "name" {
  bucket = "${local.prefix}-example-s3-bucket"
}
