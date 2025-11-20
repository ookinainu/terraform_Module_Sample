# Terraform AWS Infrastructure (VPC + Route53 + ALB + ASG)
# モジュール構成の AWS インフラ を Terraform で構築するプロジェクト

## 構成概要
VPC（Public / Private Subnet ×2）
ALB（パブリックアクセス）
Auto Scaling Group（Private Subnet ×2）
Launch Template（EC2 の設計図）
Route53（独自ドメイン → ALB ルーティング）
セキュリティグループ構成

## デプロイ方法
terraform init
terraform plan
terraform apply

## ディレクトリ構成
terraform-project/
│  main.tf
│  variables.tf
│  outputs.tf
│  versions.tf
│  .gitignore
│  README.md
│
└─ modules/
   ├─ vpc/
   │   main.tf
   │   variables.tf
   │   outputs.tf
   │
   ├─ alb/
   │   main.tf
   │   variables.tf
   │   outputs.tf
   │
   ├─ asg/
   │   main.tf
   │   variables.tf
   │
   └─ route53/
       main.tf
       variables.tf