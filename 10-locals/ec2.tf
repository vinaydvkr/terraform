resource "aws_instance" "locals-demo" {
  instance_type = var.instance_type
  ami = var.ami_id
  #vpc_security_group_ids = [aws_security_group.locals-demo.id]
  vpc_security_group_ids = [aws_security_group.locals_demo.id]

  tags = {
    Name = var.ec2_tags.Name
  }
} 

resource "aws_security_group" "locals_demo" {
  name        = "roboshop-locals-demo"
  description = "Allow TLS inbound traffic and all outbound traffic"

  ingress {
    from_port       = var.from_port
    to_port         = var.to_port
    protocol        = "-1"
    cidr_blocks      = var.cidr_blocks
  }
  
  egress {
    from_port       = var.from_port
    to_port         = var.to_port
    protocol        = "-1"
    cidr_blocks      = var.cidr_blocks
  }

  tags = {
    Name = "roboshop-locals-demo"
  }
}