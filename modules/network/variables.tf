variable "project_name" {
    description = "프로젝트 이름, 리소스 이름에 붙일 때 사용"
    type        = string
}

variable "vpc_cidr" {
    description = "VPC의 IP 주소 범위"
    type        = string
}

variable "availability_zones" {
  description = "배치할 AZ 목록"
  type        = list(string)
}

variable "public_subnet_cidrs" {
  description = "퍼블릭 서브넷 CIDR 목록"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "프라이빗 서브넷 CIDR 목록"
  type        = list(string)
}

variable "enable_nat_gateway" {
  description = "NAT 게이트웨이 생성 여부"
  type        = bool
  default     = true
}