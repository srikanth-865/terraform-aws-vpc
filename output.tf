output "Azs_info" {
  value = data.aws_availability_zones.available.names
}

output "vpc_id" {
  value = resource.aws_vpc.main.id
}
output "public_subnet_ids" {  #whatever we gave name likt these here same we use { public_subnet_ids } in module to get outputs
  value = aws_subnet.public[*].id #we can get ids all
}
output "private_subnet_ids" {
  value = aws_subnet.private[*].id
}
 output "database_subnet_ids" {
  value = aws_subnet.database[*].id
}