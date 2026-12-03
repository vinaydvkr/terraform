data "aws_ami" "devopsonline" {
  most_recent      = true
  owners           = ["ami-0055977a6e828a4f4"]

  filter {
    name   = "name"
    values = ["Redhat-9-DevOps-Practice"]
  }

  filter {
    name   = "root-device-type"
    values = ["EBS"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}
