# Webserver security group
# Allow HTTP from internet , SSH from your IP

resource "aws_security_group" "web" {
    name = "web-sg"
    description = "Allow HTTP inbound from internet"
    vpc_id = aws_vpc.main.id

    ingress {
        description = "HTTP from internet"
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    ingress {
        description = "HTTPS from internet"
        from_port = 443
        to_port = 443
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

     ingress {
        description = "SSH from internet"
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"] # restrict to your IP in production
    }

    egress {
        description = "Allow all outbound"
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    
    tags = {
      Name = "web-sg"
    }
  
}

# RDS security group
# Allow MYSQL only from webserver security group

resource "aws_security_group" "rds" {
    name = "rds-sg"
    description = "Allow MYSQL inbound from web servers only"
    vpc_id = aws_vpc.main.id

    ingress {
        description = "MYSQL from web servers only"
        from_port = 3306
        to_port = 3306
        protocol = "tcp"
        security_groups = [aws_security_group.web.id]
    }
    egress {
        description = "Allow all outbounds"
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = {
      Name = "rds-sg"
    }

}