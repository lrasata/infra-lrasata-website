output "cloudfront_url" {
  description = "CloudFront distribution url"
  value       = aws_cloudfront_distribution.cdn.domain_name
}

output "s3_bucket_name" {
  description = "Name of the S3 bucket where static files are hosted"
  value       = aws_s3_bucket.s3_bucket.bucket
}