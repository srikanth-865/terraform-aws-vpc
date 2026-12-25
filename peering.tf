resource "aws_vpc_peering_connection" "default" {
 count = var.is_peering_require? 1 : 0
  peer_vpc_id   =  data.aws_vpc.default.id  #acceptor id is default
  vpc_id        = aws_vpc.main.id    #requestor our created vpc is roboshop
  auto_accept   = true
 accepter {
    allow_remote_vpc_dns_resolution = true
  }

  requester {
    allow_remote_vpc_dns_resolution = true
  }

 
tags =  merge(
  var.vpc_peering_tags,
  local.common_tags,
  {
    Name = "${local.common_name}-default"
  }
)
}

resource "aws_route" "public_peering" {  #we are going to peer for public subnets to default vpc
  count = var.is_peering_require? 1 : 0
  route_table_id            = aws_route_table.public.id  #it is requestor roboshop
  destination_cidr_block    = data.aws_vpc.default.cidr_block  #default cidr value
  vpc_peering_connection_id = aws_vpc_peering_connection.default[count.index].id
}

resource "aws_route" "default" {
  count = var.is_peering_require ? 1 : 0
  route_table_id            = data.aws_route_table.default.id #its default acceptor id
  destination_cidr_block    = var.vpc_cidr #our roboshop vpc cidr 
  vpc_peering_connection_id = aws_vpc_peering_connection.default[count.index].id
}