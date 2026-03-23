
resource "aws_instance" "ec2" {
  ami           = var.ami
  instance_type = var.instance_type
  key_name      = var.key_name
  subnet_id     = var.subnet_id
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
  tags = merge(
    var.tags,
    {
      Name = var.instance_name
    }
  )
}
resource "aws_security_group" "ec2_sg" {
  name        = "${var.instance_name}-sg"
  description = "Security group for ${var.instance_name}"
  vpc_id      = var.vpc_id
  dynamic "ingress" {
    for_each = var.custom_ports
    content {
      from_port   = ingress.value
      to_port     = ingress.value
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
}
  }
  tags = merge(
    var.tags,
    {
      Name = "${var.instance_name}-sg"
    }
  )
}


