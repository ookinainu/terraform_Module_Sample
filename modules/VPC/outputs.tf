#outputsクラスで定義する値=Module側のmain.tfで参照する必要のある値

output "vpc_id" {
  value = aws_vpc.Terra_Mo_VPC.id
}

output "public_subnets" {
  value = [aws_subnet.Terra_Mo_PubSub1a.id, aws_subnet.Terra_Mo_PubSub1c.id]
}

output "private_subnets" {
  value = [aws_subnet.Terra_Mo_PriSub1a.id, aws_subnet.Terra_Mo_PriSub1c.id]
}

output "private_1a" {
  value = aws_subnet.Terra_Mo_PriSub1a.id
}

output "private_1c" {
  value = aws_subnet.Terra_Mo_PriSub1c.id
}
