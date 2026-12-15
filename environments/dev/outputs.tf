output "vpc_id" {
  description = "ID of the TaskFlow VPC"
  value       = module.networking.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs (ALB placement)"
  value       = module.networking.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs (nodes and pods)"
  value       = module.networking.private_subnet_ids
}

output "nat_gateway_public_ips" {
  description = "NAT egress IPs, to allowlist in MongoDB Atlas"
  value       = module.networking.nat_gateway_public_ips
}

output "eks_cluster_name" {
  description = "Name of the EKS cluster"
  value       = module.eks.eks_cluster_name
}

output "eks_cluster_endpoint" {
  description = "EKS API server endpoint"
  value       = module.eks.eks_cluster_endpoint
}

output "eks_cluster_certificate_authority" {
  description = "Base64 CA data for the EKS API"
  value       = module.eks.eks_cluster_certificate_authority
}

output "eks_node_role_arn" {
  description = "IAM role ARN used by the worker nodes"
  value       = module.eks.eks_node_role_arn
}