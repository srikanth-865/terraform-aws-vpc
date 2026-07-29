# Declare the data source for taking zone
data "aws_availability_zones" "available" {
  state = "available"
}

 data "aws_vpc" "default" {  #its default vpc in aws account and is going  connecting to created roboshop VPC
  default = true
   
 }
 data "aws_route_table" "default" {
   route_table_id = data.aws_vpc.default.main.route_table_id
 }