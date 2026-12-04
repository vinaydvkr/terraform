variable "instance_type" {
    type = map
        default = {
            dev  = "t3.micro"
            prod = "t3.small"
            uat  = "t3.medium"
    }
}

variable "ec2_tags" {
    type = map
    default = {
        Name = "roboshop-workspaces-demo"
        Environmet = "dev"
        terraform = "true"
        project = "terraform"
        component = "mongodb"
    }
}

variable "instance_type_number" {
    type = number
    default = 0
}

variable "from_port" {
    type = number
    default = 0
}

variable "to_port" {
    type = number
    default = 0
}

variable "cidr_blocks" {
    type = list
    default = ["0.0.0.0/0"]
} 