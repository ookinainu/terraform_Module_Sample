#Module/Route53
#Module側=root側から渡された値をvariables→main→outputsクラスに渡す
#var.~でvariablesクラスの変数を呼び出し

#route53
resource "aws_route53_zone" "Terra_Mo_Route53" {
    name = var.domain
}

#Aレコードの定義（Route53⇔ALB）
#Route53にwwwを紐づけ
resource "aws_route53_record" "www" {
    zone_id = aws_route53_zone.Terra_Mo_Route53.zone_id
    name    = "www"
    type    = "A"

    alias {
      name                   = var.alb_dns
      zone_id                = var.alb_zone_id
      evaluate_target_health = true
    }
}

#Aレコードの定義（Route53⇔ALB）
#Route53に対象ドメインを紐づけ
resource "aws_route53_record" "root" {
    zone_id = aws_route53_zone.Terra_Mo_Route53.zone_id
    name    = var.domain
    type    = "A"

    alias {
      name                   = var.alb_dns
      zone_id                = var.alb_zone_id
      evaluate_target_health = true
    }
}
