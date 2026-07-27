resource "aws_vpc" "main" {
  cidr_block       =  var.vpc_cidr
  instance_tenancy =  "default"
  enable_dns_hostnames = true

  tags = merge(
    var.vpc_tags,
    local.common_tags
  )
}

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id

  tags =  merge(
     var.igw_tags,
     local.common_tags
  )
  }

resource "aws_subnet" "public" {
 count = length(var.public_subnet_cidrs)  # we give lenght functions so we get 2numbers in  loop
  vpc_id     = aws_vpc.main.id
  cidr_block = var.public_subnet_cidrs[count.index] #we take values from variables 
  availability_zone = local.az_names[count.index] #we get 2 zones by countindex
  map_public_ip_on_launch = true
  tags = merge(
    var.public_subnet_tags,
    local.common_tags,
    {
    Name =  "${local.common_name}-Public- ${split("-",local.az_names[count.index])[2]}" # for split function we get specific "1a" so output is roboshop-dev-public-1a
    }
  )
}
resource "aws_subnet" "private" {
 count = length(var.private_subnet_cidrs)  # we give lenght functions so we get 2numbers in  loop
  vpc_id     = aws_vpc.main.id
  cidr_block = var.private_subnet_cidrs[count.index] #we take values from variables 
  availability_zone = local.az_names[count.index] #we get 2 zones by countindex
  map_public_ip_on_launch = false
  tags = merge(
    var.private_subnet_tags,
    local.common_tags,
    {
    Name =  "${local.common_name}-private- ${split("-",local.az_names[count.index])[2]}" # for split function we get specific "1a" so output is roboshop-dev-public-1a
    }
  )
}

resource "aws_subnet" "database" {
 count = length(var.database_subnet_cidrs)  # we give lenght functions so we get 2numbers in  loop
  vpc_id     = aws_vpc.main.id
  cidr_block = var.database_subnet_cidrs[count.index] #we take values from variables 
  availability_zone = local.az_names[count.index] #we get 2 zones by countindex
  map_public_ip_on_launch = false
  tags = merge(
    var.database_subnet_tags,
    local.common_tags,
    {
    Name =  "${local.common_name}-database- ${split("-",local.az_names[count.index])[2]}" # for split function we get specific "1a" so output is roboshop-dev-public-1a
    }
  )
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  tags =  merge(
    var.public_route_tags,
    local.common_tags,
    {
      Name = "${local.common_name}-public"
    }
  )
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id

  tags =  merge(
    var.private_route_tags,
    local.common_tags,
    {
      Name = "${local.common_name}-private"
    }
  )
}

resource "aws_route_table" "database" {
  vpc_id = aws_vpc.main.id

  tags =  merge(
    var.database_route_tags,
    local.common_tags,
    {
      Name = "${local.common_name}-database"
    }
  )
}

resource "aws_route_table_association" "public" {
  count = length(var.public_subnet_cidrs)  #as we give 2 zones1a&1b
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "private" {
  count = length(var.private_subnet_cidrs)  #as we give 2 zones1a&1b
  subnet_id      = aws_subnet.private[count.index].id
  route_table_id = aws_route_table.private.id
}

resource "aws_route_table_association" "database" {
  count = length(var.database_subnet_cidrs)  #as we give 2 zones1a&1b
  subnet_id      = aws_subnet.database[count.index].id
  route_table_id = aws_route_table.database.id
}

resource "aws_eip" "nat" {
  domain   = "vpc"
  tags = merge(
    var.eip_tags,
    local.common_tags,
     {
      Name= "${local.common_name}-NAT"
     }
  )
}

resource "aws_nat_gateway" "main" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public[0].id # we give one instance public id do we give 0

  tags = {
     Name = local.common_name
    }
}

resource "aws_route" "public" {
  route_table_id            = aws_route_table.public.id
  destination_cidr_block    = "0.0.0.0/0"
  gateway_id = aws_internet_gateway.gw.id
}

resource "aws_route" "private" {
  route_table_id            = aws_route_table.private.id
  destination_cidr_block    = "0.0.0.0/0"
  nat_gateway_id = aws_nat_gateway.main.id
}

resource "aws_route" "database" {
  route_table_id            = aws_route_table.database.id
  destination_cidr_block    = "0.0.0.0/0"
  nat_gateway_id = aws_nat_gateway.main.id
}

resource "aws_vpc_peering_connection" "default" {
count = var.is_peering_require?1:0
  peer_owner_id =  t #acceptorID
  peer_vpc_id   =  data.aws_vpc.defaul  # requestor it is roboshop
  vpc_id        = aws_vpc.main.id
  auto_accept   = true
 accepter {
    allow_remote_vpc_dns_resolution = true
  }

  requester {
    allow_remote_vpc_dns_resolution = true
  }

 
tags =  merge(
  vpc_peering_tags,
  local.common_tags
  {
    Name = "${local.common_name}-default"
  }
)
}


