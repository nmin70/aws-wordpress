# ============================================================
# S3 resources
# ============================================================
# Wordpress Media  bucket
resource "aws_s3_bucket" "media" {
  bucket        = "${var.project_tag}-${var.media_bucket}"
  force_destroy = true
  tags = {
    Name = "${var.project_tag}-${var.media_bucket}"
  }
}


resource "aws_s3_bucket_public_access_block" "wordpress-private" {
  bucket                  = aws_s3_bucket.media.id
  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}


resource "aws_s3_bucket_server_side_encryption_configuration" "wordpress-encryption" {
  bucket = aws_s3_bucket.media.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}


resource "aws_s3_bucket_versioning" "wordpress-versioning" {
  bucket = aws_s3_bucket.media.id
  versioning_configuration {
    status = "Enabled"
  }
}


resource "aws_s3_bucket_ownership_controls" "wordpress_bucket_ownership" {
  bucket = aws_s3_bucket.media.id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}


resource "aws_s3_bucket_policy" "wordpress_bucket_policy" {
  bucket = aws_s3_bucket.media.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.media.arn}/uploads/*"
      }
    ]
  })
  depends_on = [aws_s3_bucket_public_access_block.wordpress-private]
}

# Ansible SSM bucket
resource "aws_s3_bucket" "ansible_ssm" {
  bucket        = "${var.project_tag}-${var.ansible_ssm_bucket}"
  force_destroy = true
  tags = {
    Name = "${var.project_tag}-${var.ansible_ssm_bucket}"
  }
}
resource "aws_s3_bucket_public_access_block" "ansible_ssm" {
  bucket = aws_s3_bucket.ansible_ssm.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "ansible_ssm" {
  bucket = aws_s3_bucket.ansible_ssm.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
