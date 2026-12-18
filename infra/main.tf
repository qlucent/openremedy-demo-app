resource "aws_s3_bucket" "demo_assets" {
  bucket = "openremedy-demo-assets"
  acl    = "public-read"
}

resource "aws_kms_key" "demo_key" {
  description = "Demo encryption key"
}
