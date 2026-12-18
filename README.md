# Deploy a highly available 2-tier architecture consisting of a web tier and a database tier in AWS environment
UC:2 - Create and deploy a 2-tier architecture with a web and database tier using Terraform IAC.

Must Contain:
============
A custom VPC
2 public subnets for the Web server tier
2 private subnets for the database tier
Appropriate route tables
An EC2 instance with a web server(using Apache or Nginx) in each public subnet
1 RDS MYSQL instance in private subnets
Security groups configured for both web server and RDS instance
Remote state management using AWS S3, Dynamo DB
Provision the above AWS resources using IAC- Terraform and Github Actions.

Output:
======
Target Architecture
Target Technology Stack
Implementation (AWS UI/ Terraform script)
Create an understaning document based on implementation

Part-2 
======
Create Github Action workflow file that triggers on push to the main branch
The workflow should have:
=========================
Setup Terraform
Initialized Terraform
Generate Terraform plan
Static code analysis TFLint