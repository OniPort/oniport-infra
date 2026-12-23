output "public_ip" {
  value = var.enable_eip ? aws_eip.ec2[0].public_ip : aws_instance.k3s.public_ip
}

output "instance_id" {
  value = aws_instance.k3s.id
}