# DB subnet group - spans both private subnets
# RDS requires subnets in at least 2 AZs

resource "aws_db_subnet_group" "main" {
    name = "main-db-subnet-group"
    subnet_ids = [aws_subnet.private_az1.id, aws_subnet.private_az2.id]

    tags = {
      Name = "main-db-subnet-group"
    }
  
}

# RDS MYSQL Instance

resource "aws_db_instance" "mysql" {

    identifier = "main-mysql-db"
    engine = "mysql"
    engine_version = "8.0"
    instance_class = "db.t3.micro"
    allocated_storage = 20
    storage_type = "gp2"
    storage_encrypted = true

    db_name = "appdb"
    username = "admin"
    password = "Admin1234!"  # use AWS secrets manager for prod

    db_subnet_group_name = aws_db_subnet_group.main.name
    vpc_security_group_ids = [aws_security_group.rds.id]

    multi_az = true # set true for prod, aws creates standby in AZ2 automatically
    publicly_accessible = false
    skip_final_snapshot = true
    deletion_protection = false

    tags = {
      
      Name = "main-mysql-db"
    }
  
}