# # Network outputs
# output "vpc_id" {
#   description = "VPC ID"
#   value       = module.network.vpc_id
# }

# output "public_subnet_ids" {
#   description = "Public Subnet IDs"
#   value       = module.network.public_subnet_ids
# }

# output "private_subnet_ids" {
#   description = "Private Subnet IDs"
#   value       = module.network.private_subnet_ids
# }

# output "nat_gateway_id" {
#   description = "NAT Gateway ID"
#   value       = module.network.nat_gateway_id
# }

# # Security outputs
# output "alb_security_group_id" {
#   description = "ALB Security Group ID"
#   value       = module.security.alb_security_group_id
# }

# output "ec2_security_group_id" {
#   description = "EC2 Security Group ID"
#   value       = module.security.ec2_security_group_id
# }

# output "rds_security_group_id" {
#   description = "RDS Security Group ID"
#   value       = module.security.rds_security_group_id
# }

# # Load Balancer outputs
# output "alb_dns_name" {
#   description = "ALB DNS name"
#   value       = module.loadbalancer.alb_dns_name
# }

# output "alb_arn" {
#   description = "ALB ARN"
#   value       = module.loadbalancer.alb_arn
# }

# output "target_group_arn" {
#   description = "Target Group ARN"
#   value       = module.loadbalancer.target_group_arn
# }

# # Compute outputs
# output "asg_name" {
#   description = "Auto Scaling Group name"
#   value       = module.compute.asg_name
# }

# output "launch_template_id" {
#   description = "Launch Template ID"
#   value       = module.compute.launch_template_id
# }
