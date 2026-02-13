output "cluster_endpoint" {
  value = module.eks.cluster_endpoint
}

output "cluster_name" {
  value = module.eks.cluster_name
}

output "region" {
  value = "us-east-1"
}

output "vpc_id" {
  value = aws_vpc.bedrock.id
}

output "assets_bucket_name" {
  value = aws_s3_bucket.assets.bucket
}

output "dev_access_key_id" {
  value     = aws_iam_access_key.dev_view_key.id
  sensitive = true
}

output "dev_secret_access_key" {
  value     = aws_iam_access_key.dev_view_key.secret
  sensitive = true
}