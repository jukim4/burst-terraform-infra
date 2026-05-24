variable "project_name" {
  description = "프로젝트 이름, 리소스 이름에 붙일 때 사용"
  type        = string
}

variable "ami_id" {
  description = "EC2 이미지"
  type        = string
}

variable "instance_type" {
  description = "EC2 inatance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "SSH 접속용 key"
  type        = string
}

variable "ec2_security_group_id" {
  description = "EC2 방화벽, ALB에서 오는 요청만 허용"
  type        = string
}

variable "private_subnet_ids" {
  description = "EC2 subnet IDs"
  type        = list(string)
}

variable "target_group_arn" {
  description = "Target Group ARN"
  type        = string
}

variable "min_size" {
  description = "최소 서버 수"
  type        = number
  default     = 1
}

variable "max_size" {
  description = "최대 서버 수"
  type        = number
  default     = 10
}

variable "desired_capacity" {
    description = "기본 서버 수"
    type        = number
    default     = 1
}

variable "health_check_grace_period" {
  description = "앱 로딩 시간 고려(s)"
  type        = number
  default     = 300
}

# variable "root_volume_size" {
#   description = "EC2 디스크 크기(GB)"
#   type        = number
#   default     = 8
# }

variable "cpu_target_value" {
  description = "CPU 사용률 타겟(Auto Scaling)"
  type        = number
  default     = 70
}

# variable "user_data" {
#   description = "EC2 시작 자동 스크립트"
#   type = string
#   default = <<-EOF
#             #!/bin/bash
#             # User data script placeholder
#             EOF
# }