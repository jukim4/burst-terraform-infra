project_name = "project-dev"

# 비용 절감을 위한 설정
enable_nat_gateway   = false  # 개발 시 NAT 비활성화로
asg_min_size         = 0      # 미사용 시 0으로
asg_desired_capacity = 0    # 미사용 시 0으로
asg_max_size         = 5      # 개발 환경에서는 5개로 제한

instance_type = "t3.micro"  # 프리티어