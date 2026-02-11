output "vpc_id" {
  value = aws_vpc.modulevpc.id
}

output "vpcname" {
  value = var.vpc_name
}
output "env" {
  value = var.env
}

output "PublicSubnetId" {
  value = aws_subnet.modulepublicsubnet.*.id
}

output "PublicSubnetId_1" {
  value = aws_subnet.modulepublicsubnet.0.id
}

output "PrivateSubnetId" {
  value = aws_subnet.moduleprivatesubnet.*.id
}