output "vpc_id" {
  value = aws_vpc.myvpc.id
}

output "subnet" {
  value = aws_subnet.public_subnet.id
}

output "internet_gatway" {
    value = aws_internet_gateway.myigw.id
}

output "route_table"{
    value = aws_route_table.myroute.id
}

output "security_group"{
    value = aws_security_group.mysecuritygroup.id
}