# ALB Security Group
resource "aws_security_group" "alb" {
    name       = "${var.project_name}-sg-alb"
    description = "ALB Security Group"
    vpc_id      = var.vpc_id

    ingress {
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        # description = "Allow HTTP from anywhere"
    }

    ingress {
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        # description = "Allow HTTPS from anywhere"
    }

    egress {
        # 모든 포트, 어떤 프로토콜이든 자유롭게 나가도 된다
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        # description = "Allow all outbound"
    }

    # tags = {
    #   Name = "${var.project_name}-sg-alb"
    # }
}

# EC2 Security Group
resource "aws_security_group" "ec2" {
    name        = "${var.project_name}-sg-ec2"
    description = "EC2 Security Group"
    vpc_id      = var.vpc_id

    ingress {
        from_port       = var.app_port
        to_port         = var.app_port
        protocol        = "tcp"
        security_groups = [aws_security_group.alb.id]
        # description     = "Allow traffic from ALB on port ${var.app_port}"
    }

    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        # description = "Allow all outbound"
    }

    # tags = {
    #     Name = "${var.project_name}-sg-ec2"
    # }
}

# RDS Security Group
resource "aws_security_group" "rds" {
    name        = "${var.project_name}-sg-rds"
    description = "RDS Security Group"
    vpc_id      = var.vpc_id

    ingress {
        from_port       = 3306
        to_port         = 3306
        protocol        = "tcp"
        security_groups = [aws_security_group.ec2.id]
        # description     = "Allow MySQL from EC2"
    }

    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        # description = "Allow all outband"
    }

    # tags = {
    #     Name = "${var.project_name}-sg-rds"
    # }
}