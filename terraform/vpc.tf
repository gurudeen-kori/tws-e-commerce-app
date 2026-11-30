locals {
  region              = var.region
  name                = "tws-eks-cluster"
  vpc_cidr            = "10.0.0.0/16"
  public_subnet_cidr  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidr = ["10.0.3.0/24", "10.0.4.0/24"]
  availability_zones  = ["${local.region}a", "${local.region}b"]
  tags = {
    Project     = "easyshop"
    ManagedBy   = "terraform"
    Environment = "production"
  }
}

resource "aws_vpc" "EKS_VPC" {
  cidr_block           = local.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = {
    Name = "${local.name}-vpc"
  }

}
resource "aws_subnet" "public_subnet" {
  count                   = length(local.public_subnet_cidr)
  vpc_id                  = aws_vpc.EKS_VPC.id
  cidr_block              = local.public_subnet_cidr[count.index]
  availability_zone       = local.availability_zones[count.index]
  map_public_ip_on_launch = true
  tags = {
    Name = "${local.name}-subnet-${count.index + 1}"
  }


}
resource "aws_subnet" "private_subnet" {
  count                   = length(local.private_subnet_cidr)
  vpc_id                  = aws_vpc.EKS_VPC.id
  cidr_block              = local.private_subnet_cidr[count.index]
  availability_zone       = local.availability_zones[count.index]
  map_public_ip_on_launch = false
  tags = {
    Name = "${local.name}-private-subnet-${count.index + 1}"
  }

}
resource "aws_security_group" "my_sg" {
  name        = "${local.name}-sg"
  description = "Security group for ${local.name}"
  vpc_id      = aws_vpc.EKS_VPC.id

  tags = {
    Name = "${local.name}-sg"
  }
  lifecycle {
    create_before_destroy = true
  }
  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Restrict to your IP in production
  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Restrict to your IP in production
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
resource "aws_internet_gateway" "my_igw" {
  vpc_id = aws_vpc.EKS_VPC.id

  tags = {
    Name = "${local.name}-igw"
  }
}
resource "aws_eip" "my_eip" {
  domain = "vpc"

  tags = {
    Name = "${local.name}-eip"
  }
}
resource "aws_nat_gateway" "my_nat_gw" {
  allocation_id = aws_eip.my_eip.id
  subnet_id     = aws_subnet.public_subnet[0].id
  depends_on    = [aws_internet_gateway.my_igw]

  tags = {
    Name = "${local.name}-nat-gw"
  }
}
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.EKS_VPC.id

  tags = {
    Name = "${local.name}-rt"
  }
}
resource "aws_route" "private_nat_gateway" {
  route_table_id         = aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.my_nat_gw.id
}
resource "aws_route_table_association" "private_subnet_association" {
  count          = length(local.private_subnet_cidr)
  subnet_id      = aws_subnet.private_subnet[count.index].id
  route_table_id = aws_route_table.private.id
}
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.EKS_VPC.id

  tags = {
    Name = "${local.name}-public-rt"
  }
}
resource "aws_route" "public_internet_gateway" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.my_igw.id
}
resource "aws_route_table_association" "public_subnet_association" {
  subnet_id      = aws_subnet.public_subnet[count.index].id
  route_table_id = aws_route_table.public.id
  count          = length(local.public_subnet_cidr)
}   