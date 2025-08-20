resource "aws_cloudfront_distribution" "cdn" {
  enabled             = true
  default_root_object = "index.html"
  is_ipv6_enabled     = true

  origin {
    domain_name              = aws_s3_bucket.s3_bucket.bucket_regional_domain_name
    origin_access_control_id = aws_cloudfront_origin_access_control.oac.id # ensures that CloudFront can access the S3 bucket without making it public
    origin_id                = "${var.environment}-${var.app_name}-s3-bucket-origin"
  }
  # -------------------------
  # Default behavior for frontend (S3)
  # -------------------------
  default_cache_behavior {
    target_origin_id       = "${var.environment}-${var.app_name}-s3-bucket-origin"
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = ["GET", "HEAD", "OPTIONS"]
    cached_methods  = ["GET", "HEAD"]

    forwarded_values {
      query_string = false
      cookies {
        forward = "none"
      }
    }

    min_ttl     = 0
    default_ttl = 3600
    max_ttl     = 86400

    compress = true
  }


  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    cloudfront_default_certificate = "true" # Use the default ACM certificate for CloudFront for now
    ssl_support_method             = "sni-only"
    minimum_protocol_version       = "TLSv1.2_2021"
  }

  # Attach WAF ACL
  web_acl_id = aws_wafv2_web_acl.cloudfront_waf.arn

  depends_on = [
    aws_s3_bucket.s3_bucket,
    aws_cloudfront_origin_access_control.oac,
  ]
}

resource "aws_cloudfront_origin_access_control" "oac" {
  name                              = "${var.environment}-${var.app_name}-s3-oac"
  description                       = "Access control for frontend S3"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}