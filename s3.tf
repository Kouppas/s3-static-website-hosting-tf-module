resource "aws_s3_bucket" "this" {
  bucket = local.bucket_name

  tags = {
    Site   = var.site-name
    Environment = var.env
  }
}

resource "aws_s3_bucket_public_access_block" "this" {
    bucket = aws_s3_bucket.this.id

    block_public_acls       = true
    block_public_policy     = true
    ignore_public_acls      = true
    restrict_public_buckets = true
}


resource "aws_s3_object" "index-object" {
  bucket       = aws_s3_bucket.this.id
  key          = "index.html"
  content      = data.http.index.response_body
  content_type = "text/html"
  etag         = md5(data.http.index.response_body)
}
