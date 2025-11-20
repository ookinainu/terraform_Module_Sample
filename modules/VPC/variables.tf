#Module側のmain.tfで参照したい変数がある場合はこちらで定義
#root側で定義した値もしくはModule側の別のリソースのoutputsで定義した値を採用
#以下はASG/main.tfで使用
variable "project" {}
variable "cidr_block" {}
variable "cidr_public_1a" {}
variable "cidr_public_1c" {}
variable "cidr_private_1a" {}
variable "cidr_private_1c" {}