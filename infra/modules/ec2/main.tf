data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}

resource "aws_instance" "k3s" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }

  user_data = <<-EOF
              #!/bin/bash
              set -e
              curl -sfL https://get.k3s.io | sh -
              EOF

  tags = { Name = "${var.project_name}-k3s-ec2" }
}

resource "aws_eip" "ec2" {
  count    = var.enable_eip ? 1 : 0
  instance = aws_instance.k3s.id
  domain   = "vpc"
  tags     = { Name = "${var.project_name}-ec2-eip" }
}