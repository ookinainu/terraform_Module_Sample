#Module側のmain.tfで参照したい変数がある場合はこちらで定義
#root側で定義した値もしくはModule側の別のリソースのoutputsで定義した値を採用
#以下はASG/main.tfで使用
variable "project" {}
variable "vpc_id" {}
variable "private_subnets" {}
variable "alb_sg" {}
variable "target_group" {}
variable "ami" {}
variable "instance_type" {}