#VPC
resource "aws_vpc" "main" {
    cidr_block = "10.0.0.0/16"
    enable_dns_support = true
    enable_dns_hostnames = true

    tags = {
      Name = "main-vpc"
    }
  
}

#Internet Gateway
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "main-igw"
  }
}

# Public Subnets -Web tier
resource "aws_subnet" "public_az1" {
    vpc_id = aws_vpc.main.id
    cidr_block = "10.0.1.0/24"
    availability_zone = "ap-south-2a"
    map_public_ip_on_launch = true

      tags = {
      Name = "public-subnet-az1"
    }
  
}

resource "aws_subnet" "public_az2" {
    vpc_id = aws_vpc.main.id
    cidr_block = "10.0.2.0/24"
    availability_zone = "ap-south-2b"
    map_public_ip_on_launch = true

      tags = {
      Name = "public-subnet-az2"
    }
  
}

# Private subnets - Database tier
resource "aws_subnet" "private_az1" {
    vpc_id = aws_vpc.main.id
    cidr_block = "10.0.3.0/24"
    availability_zone = "ap-south-2a"

      tags = {
      Name = "private-subnet-az1"
    }
  
}

resource "aws_subnet" "private_az2" {
    vpc_id = aws_vpc.main.id
    cidr_block = "10.0.4.0/24"
    availability_zone = "ap-south-2b"

      tags = {
      Name = "private-subnet-az2"
    }
  
}

# Public Route Table - Web Tier (resources to IGW)

resource "aws_route_table" "public" {
    vpc_id = aws_vpc.main.id

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.main.id
    }

     tags = {
      Name = "public-rt"
    }
  
}

resource "aws_route_table_association" "public_az1" {
    subnet_id = aws_subnet.public_az1.id
    route_table_id = aws_route_table.public.id
  
}

resource "aws_route_table_association" "public_az2" {
    subnet_id = aws_subnet.public_az2.id
    route_table_id = aws_route_table.public.id
  
}

# Private Route table - Database Tier (no internet route)
resource "aws_route_table" "private" {
    vpc_id = aws_vpc.main.id

     tags = {
      Name = "private-rt"
    }
  
}

resource "aws_route_table_association" "private_az1" {
    subnet_id = aws_subnet.private_az1.id
    route_table_id = aws_route_table.private.id
  
}

resource "aws_route_table_association" "private_az2" {
    subnet_id = aws_subnet.private_az2.id
    route_table_id = aws_route_table.private.id
  
}
