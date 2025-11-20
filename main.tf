# Terraform AWS Infrastructure Example
# 構築構成：VPC、Route53、ALB、ASG（個人学習環境用）

#root側=実数→variables→mainクラスに値を渡す
#その後Module側のoutputsクラスからroot側のmainクラスに再度値が渡される。
#root側のmain.tfでterraform applyを実行
#以下はroot側の実数クラス、変数クラスを省略

#VPCのapply実行部
module "vpc" {
	#terraform applyの際にmodules/vpc/main.tfを参照&実行する指示
  	source = "./modules/vpc"
	#以下はModuleクラスに渡す実数
	#実数対象が少ないため今回は省略
  	project        = "terraform-Module"
  	cidr_block     = "10.0.0.0/16"
  	cidr_public_1a  = "10.0.1.0/24"
  	cidr_public_1c  = "10.0.3.0/24"
  	cidr_private_1a = "10.0.2.0/24"
  	cidr_private_1c = "10.0.4.0/24"
}

#ALBのapply実行部
module "alb" {
	#terraform applyの際にmodules/alb/main.tfを参照&実行する指示
  	source = "./modules/ALB"
	#以下はModuleクラスに渡す変数・実数
	#実数対象が少ないため今回が省略
	project        = "terraform-Module"
  	vpc_id         = module.vpc.vpc_id
  	public_subnets = module.vpc.public_subnets
}

#ASGのapply実行部
module "asg" {
	#terraform applyの際にmodules/asg/main.tfを参照&実行する指示
  	source = "./modules/asg"
	#以下はModuleクラスに渡す変数・実数
	project        = "terraform-Module"
 	vpc_id          = module.vpc.vpc_id
  	private_subnets = module.vpc.private_subnets
  	alb_sg          = module.alb.alb_sg
  	target_group    = module.alb.target_group_arn

  	ami            = "ami-064c887b4810a3134"
  	instance_type  = "t3.micro"

}

#Route53のapply実行部
module "route53" {
	#terraform applyの際にmodules/route53/main.tfを参照&実行する指示
  	source = "./modules/route53"
	#以下はModuleクラスに渡す変数・実数
  	domain     = "biz.makeup"
  	alb_dns    = module.alb.alb_dns
  	alb_zone_id = module.alb.alb_zone_id
}