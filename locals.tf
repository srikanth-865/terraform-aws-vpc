locals {  #By using thes user can't over ride values
  common_tags = {
    project = var.project
    environment = var.environment
    Name = local.common_name
    Terraform = true
  }
  az_names = slice(data.aws_availability_zones.available.names,0,2) # we get only 2 zones1a&1b specific 
  common_name = "${var.project}-${var.environment}"  
}