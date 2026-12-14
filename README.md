# alb-path-routing
UC:1 - Settingup ALB and Listener rules for different request paths

Incoming requests that can be classified based on homepage(default), register, image. Configure ALB and Listener rules to route requests to the below paths. Each of the types described below meeds to be served sepeartely. Use custom VPC and subnets ensure three EC2 instances running one AZ each. 

We have used user_data(sample below) attribute with a script that install and runs the nginx service. Further, each nginx is configured seperately to serve seperate paths:

Instance A ---> responds to root path
Instance A ---> responds to /images path
Instance A ---> responds to /register path

Access the homepage for Instance A , /images/ path for Instance B and /register/ path for Instance C.

Expected Outcome:
================

Ensure the traffic is routed correctly to the appropriate EC2 instance based on the listener rule.

Verify that the EC2 instances are serving the requests appropriately and that the ALB correctly distributes the traffic.

Homepage requests : Requests to the root URL(/) are routed to the EC2 instance in AZ1 handling the Homepage.

Images requests: Requests to the  /images are routed to the EC2 instance in AZ2 handling the images related content.

Register requests: Requests to the  /register are routed to the EC2 instance in AZ3 handling the registration related content.