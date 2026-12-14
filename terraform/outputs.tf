output "web_server_1_public_ip" {
  description = "Public IP of webserver 1 (AZ1)"
  value       = aws_instance.web_az1.public_ip

}

output "web_server_2_public_ip" {
  description = "Public IP of webserver 2 (AZ2)"
  value       = aws_instance.web_az2.public_ip

}

output "rds_endpoint" {
  description = "RDS MYSQL endpoint"
  value       = aws_db_instance.mysql.endpoint

}

output "web_server_1_url" {
  description = "URL of web server 1"
  value       = "http://${aws_instance.web_az1.public_ip}"

}

output "web_server_2_url" {
  description = "URL of web server 2"
  value       = "http://${aws_instance.web_az2.public_ip}"

}

output "rds_port" {
  description = "RDS MYSQL port"
  value       = aws_db_instance.mysql.port

}

output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id

}