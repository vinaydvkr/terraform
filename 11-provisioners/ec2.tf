
resource "aws_instance" "provisioners" {
  instance_type          = "t3.micro"
  ami                    = "ami-0055977a6e828a4f4"
  vpc_security_group_ids = [aws_security_group.provisioners.id]

  connection {
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    host     = self.public_ip
  }

  provisioner "local-exec" {
    command = "echo ${self.private_ip} > inventory.ini"
  }

  provisioner "local-exec" {
    command = "echo 'Instance created'"
  }

  provisioner "remote-exec" {
    inline = [
      "sudo dnf install nginx -y",
      "sudo systemctl start nginx",
      "sudo systemctl enable nginx",
    ]
  }

  provisioner "local-exec" {
    when    = destroy
    command = "echo 'Instance is going to be destroyed'"
  }

  tags = {
    Name = "roboshop-provisioners"
  }
}

