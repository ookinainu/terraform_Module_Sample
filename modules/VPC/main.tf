#Module/VPC
#Module側=root側から渡された値をvariables→main→outputsクラスに渡す
#var.~でvariablesクラスの変数を呼び出し

#VPC
resource "aws_vpc" "Terra_Mo_VPC" {
    cidr_block           = var.cidr_block
    enable_dns_support   = true
    enable_dns_hostnames = true

    tags = {
        Name    = "aws_VPC_Module"
        project = var.project
    }
}

#IGW
resource "aws_internet_gateway" "Terra_Mo_IGW" {
    vpc_id = aws_vpc.Terra_Mo_VPC.id

    tags = {
        Name    = "aws_IGW_Module"
        
        project = var.project
    }
}

#Route Table（Pub）
resource "aws_route_table" "Terra_Mo_PubRoute" {
    vpc_id = aws_vpc.Terra_Mo_VPC.id

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.Terra_Mo_IGW.id
    }

    tags = {
        Name    = "aws_Pub_RouteTable_Module"
        project = var.project
    }
}

#Route Table（Pri）
resource "aws_route_table" "Terra_Mo_PriRoute" {
    vpc_id = aws_vpc.Terra_Mo_VPC.id

    tags = {
        project = var.project
    }
}

#Pubサブネット（1a）
resource "aws_subnet" "Terra_Mo_PubSub1a" {
    vpc_id                  = aws_vpc.Terra_Mo_VPC.id
    #実数クラスでIPアドレスを指定
    cidr_block              = var.cidr_public_1a
    availability_zone       = "ap-northeast-1a"

    tags = {
        project = var.project
    }
}

#Priサブネット（1a）
resource "aws_subnet" "Terra_Mo_PriSub1a" {
    vpc_id            = aws_vpc.Terra_Mo_VPC.id
     #実数クラスでIPアドレスを指定
    cidr_block        = var.cidr_private_1a
    availability_zone = "ap-northeast-1a"

    tags = {
        project = var.project
    }
}

#Pubサブネット（1c）
resource "aws_subnet" "Terra_Mo_PubSub1c" {
    vpc_id                  = aws_vpc.Terra_Mo_VPC.id
    #実数クラスでIPアドレスを指定
    cidr_block              = var.cidr_public_1c
    availability_zone       = "ap-northeast-1c"

    tags = {
        project = var.project
    }
}

#Priサブネット（1c）
resource "aws_subnet" "Terra_Mo_PriSub1c" {
    vpc_id            = aws_vpc.Terra_Mo_VPC.id
     #実数クラスでIPアドレスを指定
    cidr_block        = var.cidr_private_1c
    availability_zone = "ap-northeast-1c"

    tags = {
        project = var.project
    }
}

#Pubサブネット（1a）にルートテーブルをアタッチ
resource "aws_route_table_association" "pub_a" {
  subnet_id      = aws_subnet.Terra_Mo_PubSub1a.id
  route_table_id = aws_route_table.Terra_Mo_PubRoute.id
}

#Pubサブネット（1c）にルートテーブルをアタッチ
resource "aws_route_table_association" "pub_c" {
  subnet_id      = aws_subnet.Terra_Mo_PubSub1c.id
  route_table_id = aws_route_table.Terra_Mo_PubRoute.id
}

#Priサブネット（1a）にルートテーブルをアタッチ
resource "aws_route_table_association" "pri_a" {
  subnet_id      = aws_subnet.Terra_Mo_PriSub1a.id
  route_table_id = aws_route_table.Terra_Mo_PriRoute.id
}

#Priサブネット（1c）にルートテーブルをアタッチ
resource "aws_route_table_association" "pri_c" {
  subnet_id      = aws_subnet.Terra_Mo_PriSub1c.id
  route_table_id = aws_route_table.Terra_Mo_PriRoute.id
}