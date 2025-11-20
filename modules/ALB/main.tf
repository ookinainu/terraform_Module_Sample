#Module/ALB
#Module側=root側から渡された値をvariables→main→outputsクラスに渡す
#var.~でvariablesクラスの変数を呼び出し

#ALBのSG
resource "aws_security_group" "Terra_Mo_ALBSG" {
    name   = "aws-Mo-ALB-SG"
    vpc_id = var.vpc_id

    ingress {
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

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

#ALB
resource "aws_lb" "Terra_Mo_ALB" {
    name               = "aws-Mo-ALB"
    internal           = false
    load_balancer_type = "application"
    security_groups    = [aws_security_group.Terra_Mo_ALBSG.id]
    subnets            = var.public_subnets

    tags = {
        project = var.project
    }
}

#ALBのTG
resource "aws_lb_target_group" "Terra_Mo_ALBTG" {
    name     = "aws-Mo-ALB-TG"
    port     = 8080
    protocol = "HTTP"
    vpc_id   = var.vpc_id

    health_check {
        path                = "/"
        interval            = 30
        timeout             = 5
        healthy_threshold   = 2
        unhealthy_threshold = 2
    }

    tags = {
        project = var.project
    }
}

#ALBのリスナー
resource "aws_lb_listener" "Terra_Mo_Lisner" {
    load_balancer_arn = aws_lb.Terra_Mo_ALB.arn
    port              = 80
    protocol          = "HTTP"

    default_action {
        type             = "forward"
        target_group_arn = aws_lb_target_group.Terra_Mo_ALBTG.arn
    }
}
