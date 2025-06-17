#-----------------------------------
# S3バケット設定（WordPress Media用）
#-----------------------------------
# bucket名: your-wordpress-media-bucket
resource "aws_s3_bucket" "wordpress-s3" {
  bucket        = "your-wordpress-media-bucket"
  force_destroy = true  
  tags = {
    Name = "your-wordpress-media-bucket"
  }
}

# パブリックアクセス設定
resource "aws_s3_bucket_public_access_block" "wordpress-private" {
  bucket                  = aws_s3_bucket.wordpress-s3.id
  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# サーバーサイド暗号化設定（SSE-S3）
resource "aws_s3_bucket_server_side_encryption_configuration" "wordpress-encryption" {
  bucket = aws_s3_bucket.wordpress-s3.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# バージョニング設定
resource "aws_s3_bucket_versioning" "wordpress-versioning" {
  bucket = aws_s3_bucket.wordpress-s3.id
  versioning_configuration {
    status = "Enabled"
  }
}

# オブジェクト所有権設定
resource "aws_s3_bucket_ownership_controls" "wordpress_bucket_ownership" {
  bucket = aws_s3_bucket.wordpress-s3.id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

# バケットポリシー
resource "aws_s3_bucket_policy" "wordpress_bucket_policy" {
  bucket = aws_s3_bucket.wordpress-s3.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.wordpress-s3.arn}/uploads/*"
      }
    ]
  })
  depends_on = [aws_s3_bucket_public_access_block.wordpress-private]
}