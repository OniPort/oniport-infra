output "vpc_id"           { value = aws_vpc.this.id }
output "public_subnet_id" { value = aws_subnet.public_a.id }
output "all_subnet_ids"   { value = [aws_subnet.public_a.id, aws_subnet.public_b.id] }
output "ec2_sg_id"        { value = aws_security_group.ec2.id }
output "nat_public_ip"    { value = var.enable_nat_gateway ? aws_eip.nat[0].public_ip : "disabled" }