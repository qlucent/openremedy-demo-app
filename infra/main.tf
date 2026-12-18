resource "aws_s3_bucket" "demo_assets" {
  bucket = "openremedy-demo-assets"
  acl    = "private"
  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }
  versioning {
    enabled = true
  }
}

resource "aws_kms_key" "demo_key" {
  description = "Demo encryption key"
  enable_key_rotation = true
}
