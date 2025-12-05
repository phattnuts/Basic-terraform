provider "aws" {
    region = "us-east-2"

    default_tags {
      tags = {
        Env = "dev"
      }
      }
    }
  

resource "aws_vpc" "vpc" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name= "David-vpc"
  }
  }

resource "aws_subnet" "subnet" {
  vpc_id     = aws_vpc.vpc.id
  cidr_block = "10.0.1.0/24"
  availability_zone = "us-east-2a"
  tags = {
    Name = "David-public-subnet"
  }
}
resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name = "david-igw"
  }
}
resource "aws_route_table" "RT" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }

  tags = {
    Name = "David-RT"
  }
}
resource "aws_route_table_association" "RTA" {
  subnet_id      = aws_subnet.subnet.id
  route_table_id = aws_route_table.RT.id
  
}