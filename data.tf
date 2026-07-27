# Declare the data source for taking zone
data "aws_availability_zones" "available" {
  state = "available"
}

 data "aws_vpc" "default" {  #its default vpc in aws account and is going  connecting to created roboshop VPC
  default = true
   
 }