resource "aws_vpc" "newbmwvpc" {
  cidr_block = var.block1
  tags = {
    name = "newbmwvpc"
  }
}

resource "aws_subnet" "pubsub1" {
  vpc_id = aws_vpc.newbmwvpc.id
  cidr_block = var.block2
  availability_zone = "us-west-1a"
  map_public_ip_on_launch = true
  tags = {
    name = "pubsub1"
  }
}

resource "aws_subnet" "pubsub2" {
  vpc_id = aws_vpc.newbmwvpc.id
  cidr_block = var.block3
  availability_zone = "us-west-1c"
  map_public_ip_on_launch = true
  tags = {
    name = "pubsub2"
  }
}

resource "aws_internet_gateway" "bmw_igw" {
  vpc_id = aws_vpc.newbmwvpc.id
  tags = {
    name = "bmw_igw"
  }
}

resource "aws_route_table" "bmw_rt" {
  vpc_id = aws_vpc.newbmwvpc.id
  route {
    cidr_block = var.block4
    gateway_id = aws_internet_gateway.bmw_igw.id
  }
  tags = {
      name = "bmw_RT"
    }
  }

resource "aws_route_table_association" "routeassociate1" {
  route_table_id = aws_route_table.bmw_rt.id
  subnet_id      = aws_subnet.pubsub1.id
}
resource "aws_route_table_association" "routeassociate2" {
    route_table_id= aws_route_table.bmw_rt.id
    subnet_id = aws_subnet.pubsub2.id
}
