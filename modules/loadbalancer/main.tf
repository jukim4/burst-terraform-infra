# Application Load Balancer
resource "aws_lb" "main" {
    name               = "${var.project_name}-alb"
    # public alb
    internal           = false
    load_balancer_type = "application"
    security_groups    = [var.alb_security_group_id]
    subnets            = var.public_subnet_ids

    enable_deletion_protection = var.enable_deletion_protection

    # tags = {
    #     Name = "${var.project_name}-alb"
    # }
}

# Target Group
resource "aws_lb_target_group" "main" {
    name = "${var.project_name}-tg"
    port = var.target_port
    protocol = "HTTP"
    vpc_id = var.vpc_id

    health_check {
        enabled             = true
        healthy_threshold   = var.health_check_healthy_threshold
        unhealthy_threshold = var.health_check_unhealthy_threshold
        timeout             = var.health_check_timeout
        interval            = var.health_check_interval
        path                = var.health_check_path
        protocol            = "HTTP"
        matcher             = "200"
    }

    deregistration_delay = var.deregistration_delay

    # tags = {
    #     Name = "${var.project_name}-tg"
    # }
}

# ALB Listener - HTTP
resource "aws_lb_listener" "http" {
    load_balancer_arn = aws_lb.main.arn
    port              = 80
    protocol          = "HTTP"

    default_action {
      type             = "forward"
      target_group_arn = aws_lb_target_group.main.arn

      forward {
        target_group {
          arn    = aws_lb_target_group.main.arn
          weight = 1
        }

        stickiness {
          enabled  = false
          duration = 3600
        }
      }
    }
}