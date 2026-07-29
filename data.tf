# Declare the data source for taking zone
data "aws_availability_zones" "available" {
  state = "available"
}

 data "aws_vpc" "default" {  #its default vpc in aws account and is going  connecting to created roboshop VPC
 count   = var.is_peering_require ? 1 : 0
  default = true
   
 }
 data "aws_route_table" "default" {
  count   = var.is_peering_require ? 1 : 0
   route_table_id = data.aws_vpc.default[0].main_route_table_id
 }