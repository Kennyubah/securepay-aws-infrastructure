##############################################################
# Networking Resources
#
# This file provisions the SecurePay virtual network,
# including the VPC, subnets, Internet Gateway,
# route tables, and routing associations.
##############################################################

resource "aws_vpc" "securepay_vpc" {

  cidr_block           = local.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = merge(
    local.common_tags,
    {
      Name = "SecurePay-VPC"
    }
  )
}
resource "aws_internet_gateway" "securepay_igw" {

  vpc_id = aws_vpc.securepay_vpc.id

  tags = merge(
    local.common_tags,
    {
      Name = "SecurePay-InternetGateway"
    }
  )
}
resource "aws_subnet" "public_subnet" {

  vpc_id                  = aws_vpc.securepay_vpc.id
  cidr_block              = local.public_subnet_cidr
  availability_zone       = local.availability_zone
  map_public_ip_on_launch = true

  tags = merge(
    local.common_tags,
    {
      Name = "SecurePay-PublicSubnet"
    }
  )
}
resource "aws_subnet" "private_subnet" {

  vpc_id            = aws_vpc.securepay_vpc.id
  cidr_block        = local.private_subnet_cidr
  availability_zone = local.availability_zone

  tags = merge(
    local.common_tags,
    {
      Name = "SecurePay-PrivateSubnet"
    }
  )
}
resource "aws_route_table" "public_route_table" {

  vpc_id = aws_vpc.securepay_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.securepay_igw.id
  }

  tags = merge(
    local.common_tags,
    {
      Name = "SecurePay-PublicRouteTable"
    }
  )
}

resource "aws_route_table_association" "public_subnet_association" {

  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_route_table.id
}
resource "aws_route_table_association" "private_subnet_association" {

  subnet_id      = aws_subnet.private_subnet.id
  route_table_id = aws_route_table.private_route_table.id
}

resource "aws_route_table" "private_route_table" {

  vpc_id = aws_vpc.securepay_vpc.id

  tags = merge(
    local.common_tags,
    {
      Name = "SecurePay-PrivateRouteTable"
    }
  )
}
