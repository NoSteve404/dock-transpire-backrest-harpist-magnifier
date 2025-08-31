output "website_bucket_name" {
  description = "Bucket Name (ID)"
  value       = aws_s3_bucket.www.id
}

output "bucket_endpoint" {
  description = "Bucket endpoint"
  value       = aws_s3_bucket_website_configuration.www.website_endpoint
}

output "domain_name" {
  description = "Website endpoint"
  value       = aws_s3_bucket.www.id
}