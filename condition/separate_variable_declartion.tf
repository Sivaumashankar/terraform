variable "ami" {
    type = string
    default = "ami-09c813fb71547fc4f"
    description = "this is rhel 9 ami"
  
}
variable "instance_type" {
    type = string
    default = "t3.micro"
    description = "instance type to use"
  
}
variable "environment" {
    default = "prod"
  
}

variable "ec2_tags" {
    type = map
    default = {
        Name=" tag name"
        description=" tag desc"
        project="expense"
        environment=" dev"
        component="backend"
        Purpose="pruporse tag"
    }
  
}

#security group variables
variable "to_port" {
    default = 22
    type = number
  
}

variable "from_port" {
    type = number
    default = 22
  
}

variable "cidr_blocks" {
    type = list(string)
    default = [ "0.0.0.0/0" ]
  
}

variable "protocol" {
    default = "tcp"
    type = string
  
}
variable "sg_tag" {
    type = map
    default = {
        name= "sg name tag"
        description="sg desc"
    }
}