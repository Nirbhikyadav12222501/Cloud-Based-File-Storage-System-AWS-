resource "random_id" "bucket_hex" {
  byte_length = 4
}

resource "aws_s3_bucket" "files" {
  bucket = "${var.project_name}-files-${random_id.bucket_hex.hex}"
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

  lifecycle_rule {
    id      = "temp-expire"
    enabled = true

    prefix = "temp/"

    expiration {
      days = 30
    }
  }

  tags = {
    Name = "${var.project_name}-files"
  }
}

# Optionally enable bucket policy for encryption/enforce TLS here (example omitted).
