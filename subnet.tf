resource "aws_subnet" "modulepublicsubnet" {
  count                   = length(var.public_subnet_cidr)
  vpc_id                  = aws_vpc.modulevpc.id
  availability_zone       = element(var.az, count.index)
  cidr_block              = element(var.public_subnet_cidr, count.index)
  map_public_ip_on_launch = true
  tags = {
    "Name" = "${var.vpc_name}-Public-Subnet-${count.index + 1}"
  }
}
resource "aws_subnet" "moduleprivatesubnet" {
  count             = length(var.private_subnet_cidr)
  vpc_id            = aws_vpc.modulevpc.id
  availability_zone = element(var.az, count.index)
  cidr_block        = element(var.private_subnet_cidr, count.index)
  tags = {
    "Name" = "${var.vpc_name}-Private-Subnet-${count.index + 1}"
  }
}
