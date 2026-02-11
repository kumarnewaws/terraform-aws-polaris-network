resource "aws_vpc" "modulevpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  tags = {
    Name = var.vpc_name
    Env  = var.env
  }
}

resource "aws_internet_gateway" "moduleigw" {
  vpc_id = aws_vpc.modulevpc.id
  tags = {
    "Name" = "${var.vpc_name}-IGW"
  }
}
