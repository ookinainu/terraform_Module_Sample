terraform {
    #Terrefromのバージョンを指定
    required_version = ">= 1.4.0"
    #AWSのプロバイダーのバージョンを指定
    #プロバイダー=Terraform→AWS APIのプラグイン
    required_providers {
        aws = {
        source  = "hashicorp/aws"
        #AWSに繋ぐためのプラグインのバージョン
        #Terraform→AWS Provider→AWS API
        #実務ではチーム開発の場合、バージョン固定必須
        #version = "~> 6.0"は6.0～6.xの最新に自動設定
        version = "~> 6.0"
        }
    }
}

provider "aws" {
    region = "ap-northeast-1"
}
