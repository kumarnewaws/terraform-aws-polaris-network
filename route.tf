resource "aws_route_table" "modulePublicRTB" {
  vpc_id = aws_vpc.modulevpc.id
  tags = {
    "Name" = "${var.vpc_name}-Public-RTB"
  }
  route {
    gateway_id = aws_internet_gateway.moduleigw.id
    cidr_block = "0.0.0.0/0"
  }
}

resource "aws_route_table_association" "modulePublicRTBAssociation" {
  count          = length(var.public_subnet_cidr)
  route_table_id = aws_route_table.modulePublicRTB.id
  subnet_id      = element(aws_subnet.modulepublicsubnet.*.id, count.index)
}

resource "aws_route_table" "modulePrivateRTB" {
  vpc_id = aws_vpc.modulevpc.id
  tags = {
    "Name" = "${var.vpc_name}-Private-RTB"
  }
}
resource "aws_route" "nat_route" {
  count                  = var.env == "Prod" ? 1 : 0
  route_table_id         = aws_route_table.modulePrivateRTB.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = var.NGW_ID
}
resource "aws_route_table_association" "modulePrivateRTBAssociation" {
  count          = length(var.private_subnet_cidr)
  route_table_id = aws_route_table.modulePrivateRTB.id
  subnet_id      = element(aws_subnet.moduleprivatesubnet.*.id, count.index)
}
