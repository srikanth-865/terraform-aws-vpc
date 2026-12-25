variable "vpc_cidr" {  #main we declare for our VPC 
    type = string
    default = "10.0.0.0/16" 
}

variable "project" {
  type = string
}
variable "environment" {
  type = string
}
variable "vpc_tags" {   #Users can write anything overdriding
  type = map
  default = {}
  }
variable "igw_tags" {
    type = map
    default = {}
}

variable "public_subnet_cidrs" {  # as we require two subnets us-east-1a&b for two availability zones 
  type = list
  default = ["10.0.1.0/24","10.0.2.0/24"]
  }

  variable "private_subnet_cidrs" {  # as we require two subnets us-east-1a&b for two availability zones 
  type = list
  default = ["10.0.11.0/24","10.0.12.0/24"]
  }

  variable "database_subnet_cidrs" {  # as we require two subnets us-east-1a&b for two availability zones 
  type = list
  default = ["10.0.21.0/24","10.0.22.0/24"]
  }

variable "public_subnet_tags" {
    type = map
    default = { }
  }
  variable "private_subnet_tags" {
    type = map
    default = { }
  }
  variable "database_subnet_tags" {
    type = map
    default = { }
  }
  
  variable "public_route_tags" {
    type = map
  default = {}
  }
  
  variable "private_route_tags" {
    type = map
  default = {}
  }
  
  variable "database_route_tags" {
    type = map
  default = {}
  }
  
  variable "eip_tags" {
    type = map
    default = {}
  }
  variable "is_peering_require" {  # we directly give false if i want peer declare true in vpc-test
    default = false 
    type = bool
    
  }
  variable "vpc_peering_tags" {
    type = map
  default = {}
  }