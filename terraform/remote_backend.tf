# Terraform remote backend configuration for AWS S3 and DynamoDB
resource "aws_s3_bucket" "terraform_state" {
  bucket        = "${var.region}-${var.name}-terraform-state"
  force_destroy = true
}
# Enable versioning for the S3 bucket to maintain state history
resource "aws_s3_bucket_versioning" "terraform_state" {
  bucket = aws_s3_bucket.terraform_state.id
  versioning_configuration {
    status = "Enabled"
  }
}
# Block public access to the S3 bucket
resource "aws_s3_bucket_public_access_block" "public_access" {
  bucket                  = aws_s3_bucket.terraform_state.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
# Dynamo DB table for Terraform state locking
resource "aws_dynamodb_table" "terraform_locks" {
  name         = "${var.name}-terraform-locks"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"
  attribute {
    name = "LockID"
    type = "S"
  }
}