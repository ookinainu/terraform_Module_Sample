#outputsクラスで定義する値=root側のmain.tf及びModule側の別リソースのmain.tfで参照する必要のある値

output "alb_dns" {
    value = aws_lb.Terra_Mo_ALB.dns_name
}

output "alb_zone_id" {
    value = aws_lb.Terra_Mo_ALB.zone_id
}

output "target_group_arn" {
    value = aws_lb_target_group.Terra_Mo_ALBTG.arn
}

output "alb_sg" {
    value = aws_security_group.Terra_Mo_ALBSG.id
}