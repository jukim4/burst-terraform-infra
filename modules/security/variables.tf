variable "project_name" {
    description = "프로젝트 이름, 리소스 이름에 붙일 때 사용"
    type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "app_port" {
  description = "Application port (EC2)"
  type        = number
  default     = 8080
}