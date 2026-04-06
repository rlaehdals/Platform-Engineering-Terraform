resource "aws_vpc" "vpc" {
  cidr_block                       = var.vpc_cidr
  assign_generated_ipv6_cidr_block = true
  enable_dns_hostnames             = true
  enable_dns_support               = true

  tags = {
    Name        = "${var.env}-vpc"
    Environment = "${var.env}"
  }
}


data "aws_availability_zones" "azs" {
  state = "available"
}

resource "aws_subnet" "public_subnet" {
  count                   = var.sub_count
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = cidrsubnet(var.vpc_cidr, 8, (count.index + 3) * 32)
  availability_zone       = data.aws_availability_zones.azs.names[count.index]
  map_public_ip_on_launch = true
  tags = {
    "Name" = "${var.env}-public-subnet"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc.id
  tags = {
    Name = "${var.env}-gw"
  }
}


resource "aws_route_table" "public_rtb" {
  count  = var.sub_count
  vpc_id = aws_vpc.vpc.id

  tags = {
    "Name" = "${var.env}-public-rtb-${count.index}"
  }
}

resource "aws_egress_only_internet_gateway" "egress" {
  vpc_id = aws_vpc.vpc.id
}

resource "aws_route" "public_internet_gateway" {
  count                  = var.sub_count
  route_table_id         = aws_route_table.public_rtb[count.index].id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}

resource "aws_route_table_association" "public_rtb" {
  count          = var.sub_count
  route_table_id = aws_route_table.public_rtb[count.index].id
  subnet_id      = aws_subnet.public_subnet[count.index].id
}
