# Launch Template
resource "aws_launch_template" "main" {
    # EC2 정의 템플릿
    name          = "${var.project_name}-launch-template"
    description   = "Spring Boot EC2 템플릿"
    image_id      = var.ami_id
    instance_type = var.instance_type
    key_name      = var.key_name

    # network_interfaces {
    #   associate_public_ip_address = false
    #   security_groups             = [var.ec2_security_group_id]
    # }

    vpc_security_group_ids = [var.ec2_security_group_id]

    # block_device_mappings {
    #   device_name = "/dev/xvda"

    #   ebs {
    #     volume_size           = var.root_volume_size
    #     volume_type           = "gp3"
    #     delete_on_termination = true
    #   }
    # }

    # tag_specifications {
    #   resource_type = "instance"
    # }

    # tags = {
    #     Name = "${var.project_name}-instance"
    # }

    metadata_options {
      http_tokens                 = "required"
      http_put_response_hop_limit = 2
      http_endpoint               = "enabled"
    }

    # ✅ 수정 필요
    # user_data = base64encode(var.user_data)
}

# Auto Scaling Group
resource "aws_autoscaling_group" "main" {
  name                      = "${var.project_name}-asg"
  vpc_zone_identifier       = var.private_subnet_ids
  target_group_arns         = [var.target_group_arn]
  health_check_type         = "ELB"
  health_check_grace_period = var.health_check_grace_period

  min_size         = var.min_size
  max_size         = var.max_size
  desired_capacity = var.desired_capacity

  force_delete                     = false
  force_delete_warm_pool           = false
  ignore_failed_scaling_activities = false
  wait_for_capacity_timeout        = "10m"

  launch_template {
    id      = aws_launch_template.main.id
    version = "$Default"
  }

  enabled_metrics = [
    "GroupDesiredCapacity",      # 원하는 서버 개수
    "GroupInServiceInstances",   # 정상적으로 동작하는 EC2 개수
    "GroupMaxSize",              # 최대 서버 개수
    "GroupMinSize",              # 최소 서버 개수
    "GroupPendingInstances",     # 생성 중이 EC2 개수
    "GroupStandbyInstances",     # 대기 상태 EC2
    "GroupTerminatingInstances", # 삭제 중이 EC2 개수
    "GroupTotalInstances",       # 전체 EC2 개수
    "GroupTerminatingCapacity",
    "WarmPoolPendingRetainedCapacity",
    "GroupPendingCapacity",
    "WarmPoolPendingCapacity",
    "WarmPoolTerminatingCapacity",
    "GroupInServiceCapacity",
    "WarmPoolWarmedCapacity",
    "GroupAndWarmPoolDesiredCapacity",
    "GroupAndWarmPoolTotalCapacity",
    "WarmPoolTotalCapacity",
    "GroupTerminatingRetainedInstances",
    "GroupTotalCapacity",
    "WarmPoolMinSize",
    "WarmPoolDesiredCapacity",
    "GroupStandbyCapacity",
    "GroupTerminatingRetainedCapacity",
    "WarmPoolTerminatingRetainedCapacity"
  ]

  lifecycle {
    ignore_changes = [ 
      force_delete,
      force_delete_warm_pool,
      ignore_failed_scaling_activities,
      wait_for_capacity_timeout
     ]
  }

  # tag {
  #   key                 = "Name"
  #   value               = "${var.project_name}-asg-instance"
  #   propagate_at_launch = true
  # }
}

# Auto Scaling Policy - Target Tracking (CPU)
resource "aws_autoscaling_policy" "cpu_target" {
  name                   = "Target Tracking Policy"
  autoscaling_group_name = aws_autoscaling_group.main.name
  policy_type            = "TargetTrackingScaling" # 특정 값을 유지하도록 자동 조절

  target_tracking_configuration {
    predefined_metric_specification {
      # EC2 평균 CPU 사용률을 유지
      predefined_metric_type = "ASGAverageCPUUtilization"
    }

    target_value = var.cpu_target_value
  }
}