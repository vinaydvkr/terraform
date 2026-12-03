resource "aws_instance" "roboshop" {
  count = 10
  instance_type =  var.instance_type
  ami = var.ami_id
  vpc_security_group_ids = [
      aws_security_group.common.id,
      aws_security_group.roboshop[count.index].id
      ]

  tags = {
    Name = "${var.project}-${var.environment}-${var.instance[count.index]}"
  }
} 

resource "aws_security_group" "common" {
  name        = "${var.project}-${var.environment}-common"
  description = "A common security group for all the resources"

  egress {
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project}-${var.environment}-common"
  }
}


resource "aws_security_group" "roboshop" {
  count = 10
  name        = "${var.project}-${var.environment}-${var.instance[count.index]}"
  description = "A common security group for all the resources"

  egress {
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project}-${var.environment}-${var.instance[count.index]}"
  }
}