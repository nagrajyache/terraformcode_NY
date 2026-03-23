output "public_subnet_ids" {
  value = [for s in values(aws_subnet.public) : s.id]
}

output "private_subnet_ids" {
  value = [for s in values(aws_subnet.private) : s.id]
}

output "vpc_id" {
  value = aws_vpc.custom_vpc.id
}

output "nat_gateway_id" {
  value = aws_nat_gateway.nat.id
}

