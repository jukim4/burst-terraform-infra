variable "project_name" {
    description = "프로젝트 이름, 리소스 이름에 붙일 때 사용"
    type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "public_subnet_ids" {
  description = "퍼블릭 서브넷 ID 목록"
  type        = list(string)
}

variable "alb_security_group_id" {
    description = "ALB 방화벽"
    type        = string
}

variable "target_port" {
    description = "ALB가 요청을 넘겨줄 port"
    type        = number
    default     = 8080
}

variable "enable_deletion_protection" {
    description = "ALB 삭제 방지"
    type        = bool
    default     = false
}

variable "health_check_path" {
    description = "ALB Health Check"
    type        = string
    default     = "/"
}

variable "health_check_interval" {
    description = "Health Check Interval(s)"
    type        = number
    default     = 30
}

variable "health_check_timeout" {
    description = "Health Check Timeout(s)"
    type        = number
    default     = 5
}

variable "health_check_healthy_threshold" {
    description = "정상 횟수 임계값"
    type        = number
    default     = 5
}

variable "health_check_unhealthy_threshold" {
    description = "비정상 횟수 임계값"
    type        = number
    default     = 2
}

variable "deregistration_delay" {
    description = "기존 요청이 끊날 때까지 기다림(s)"
    type        = number
    default     = 300
}