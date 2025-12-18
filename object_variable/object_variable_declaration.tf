variable "ingress" {
    type = object({
      from_port = number
      to_port= number
      protocol= string
      cidr_blocks= list(string) 
    })
    default = {
      from_port = 22
      to_port = 22
      protocol = "tcp"
      cidr_blocks = [ "0.0.0.0/0" ]
    }
}

variable "egress" {
    type = object({
      from_port = number
      to_port= number
      protocol= string
      cidr_blocks= list(string) 
    })
    default = {
      from_port = 0
      to_port = 0
      protocol = "-1"
      cidr_blocks = [ "0.0.0.0/0" ]
    }
}

variable "object_sg_tag" {
    type = map(string)
    default = {
        Name= "sg name tag"
        description="sg desc"
    }
}
 #ec2 resources
variable "ec2_config_tags" {
  type = map(string)
  default = {
    Name        = " obj tag name"
    description = " obj tag desc"
    project     = "obj expense"
    environment = "dev"
    component   = "backend"
    Purpose     = "purpose tag"
  }
}


variable "ec2_config" {
    type = object({
      ami = string
      instance_type= string
    })
    default = {
      ami = "ami-09c813fb71547fc4f"
      instance_type = "t3.micro"
    }
  
}