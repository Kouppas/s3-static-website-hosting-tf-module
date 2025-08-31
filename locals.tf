locals {
  bucket_name = "${var.env}-${var.site_name}-hosting"
}

data "http" "index" {
  url = var.index_file_url
  
  # Optional: Add headers if needed
  request_headers = {
    Accept = "text/html"
  }
}