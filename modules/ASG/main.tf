#EC2のSG
resource "aws_security_group" "Terra_Mo_ASGSG" {
    name   = "aws-Mo-ASG-SG"
    vpc_id = var.vpc_id
    #インバウンドルール
    ingress {
        from_port       = 8080
        to_port         = 8080
        protocol        = "tcp"
        #ALBのSGを適用
        security_groups = [var.alb_sg]
    }
    #アウトバウンドルール
    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = {
        project = var.project
    }
}

#ASGの設計図（Launch Template）
resource "aws_launch_template" "Terra_Mo_ASGLT" {
    name_prefix   = "aws-Mo-LT"
    image_id      = var.ami
    instance_type = var.instance_type

    network_interfaces {
        security_groups             = [aws_security_group.Terra_Mo_ASGSG.id]
        associate_public_ip_address = false
    }

    tag_specifications {
        resource_type = "instance"

    tags = {
        Name    = "aws_EC2_ASG"
        project = var.project
    }
    }
}

#ASG
resource "aws_autoscaling_group" "asg" {
    name               = "aws-Mo-ASG"
    desired_capacity   = 2
    max_size           = 4
    min_size           = 2
    vpc_zone_identifier = var.private_subnets

    launch_template {
        id      = aws_launch_template.Terra_Mo_ASGLT.id
        version = "$Latest"
    }

    #ALBのターゲットグループを指定
    target_group_arns = [var.target_group]
    #ヘルスチェックの対象を指定
    health_check_type            = "ELB"
    health_check_grace_period    = 300

    tag {
        key                 = "project"
        value               = var.project
        propagate_at_launch = true
    }
}