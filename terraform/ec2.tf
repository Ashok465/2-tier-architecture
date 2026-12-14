# web server 1 - AZ1

resource "aws_instance" "web_az1" {
  ami                    = "ami-0a04de60f020fc0f0"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.public_az1.id
  vpc_security_group_ids = [aws_security_group.web.id]
  availability_zone      = "ap-south-2a"

  user_data = <<-EOF
      #!/bin/bash
      yum update -y
      yum install -y nginx
      systemctl start nginx
      systemctl enable nginx
      echo "<h1>Web server 1 -AZ1</h1>" > /usr/share/nginx/html/index.html
    EOF

  tags = {
    Name = "web-server-az1"
  }

}

# web server 2 - AZ2

resource "aws_instance" "web_az2" {
  ami                    = "ami-0a04de60f020fc0f0"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.public_az2.id
  vpc_security_group_ids = [aws_security_group.web.id]
  availability_zone      = "ap-south-2b"

  user_data = <<-EOF
      #!/bin/bash
      yum update -y
      yum install -y nginx
      systemctl start nginx
      systemctl enable nginx
      echo "<h1>Web server 2 -AZ2</h1>" > /usr/share/nginx/html/index.html
    EOF

  tags = {
    Name = "web-server-az2"
  }

}
