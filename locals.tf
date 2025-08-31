locals {
  bucket_name = "${var.env}-${var.site-name}-hosting"
}

data "http" "index" {
  url = var.index-file-url
  
  # Optional: Add headers if needed
  request_headers = {
    Accept = "text/html"
  }
}