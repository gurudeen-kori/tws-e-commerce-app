output "eks_cluster_name" {
  value       = module.eks.cluster_id
  description = "The name of the EKS cluster"

}
output "eks_cluster_endpoint" {
  value       = module.eks.cluster_endpoint
  description = "The endpoint of the EKS cluster"

}
output "eks_cluster_security_group_id" {
  value       = module.eks.cluster_security_group_id
  description = "The security group ID of the EKS cluster"
}
output "eks_cluster_arn" {
  value       = module.eks.cluster_arn
  description = "The ARN of the EKS cluster"
}
output "ec2_instance_ip" {
  value       = aws_instance.terraform-server.public_ip
  description = "The public IP address of the EC2 instance"
}