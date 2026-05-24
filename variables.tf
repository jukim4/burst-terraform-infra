variable "aws_region" {
  description = "AWS Region"
  type        = string
  default     = "ap-northeast-2"
}

variable "project_name" {
  description = "프로젝트 이름, 리소스 이름에 붙일 때 사용"
  type        = string
  default     = "project"
}

# Network variable
variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.0.0.0/16"  
}

variable "availability_zones" {
  description = "Availability Zones"
  type        = list(string)
  default     = [ "ap-northeast-2a", "ap-northeast-2b" ]
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDR blocks"
  type        = list(string)
  default     = [ "10.0.0.0/20", "10.0.16.0/20" ]
}

variable "private_subnet_cidrs" {
  description = "Private subnet CIDR blocks"
  type        = list(string)
  default     = [ "10.0.128.0/20", "10.0.144.0/20" ]
}

variable "enable_nat_gateway" {
  description = "Enable Nat Gateway"
  type        = bool
  default     = true
}

# Security variables
variable "app_port" {
  description = "Application port (EC2)"
  type        = number
  default     = 8080
}

# Load Balancer variables
variable "enable_deletion_protection" {
    description = "ALB 삭제 방지"
    type        = bool
    default     = false
}

# Compute variables
variable "ami_id" {
  description = "EC2 이미지"
  type        = string
  default     = "ami-087e08db3e40f7429"
}

variable "instance_type" {
  description = "EC2 inatance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "SSH 접속용 key"
  type        = string
  default     = "project-key"
}

variable "asg_min_size" {
  description = "최소 서버 수"
  type        = number
  default     = 1
}

variable "asg_max_size" {
  description = "최대 서버 수"
  type        = number
  default     = 10
}

variable "asg_desired_capacity" {
    description = "기본 서버 수"
    type        = number
    default     = 1
}

variable "asg_cpu_target_value" {
  description = "CPU 사용률 타겟(Auto Scaling)"
  type        = number
  default     = 70
}

variable "user_data" {
  description = "EC2 시작 자동 스크립트"
  type = string
  default = <<-EOF
            #!/bin/bash
            # User data script placeholder
            # Add your Spring Boot application setup here
            EOF
}