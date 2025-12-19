data "aws_ami" "joindevops" {
  #executable_users = ["self"] #nenu excute chese or naku permission unave launch chae
  most_recent      = true #latestami
  #name_regex       = "^myami-[0-9]{3}"
  #owners           = ["self"]
  owners           = ["973714476881"] #ami id if u know give or else excutable 

filter {
    name   = "name"
    values = ["RHEL-9-DevOps-Practice"]
  } 
  # name_regex = "^RHEL-9-DevOps-Practice"

filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

#vpc default
data "aws_vpc" "default" {
  default = true
}

/* output  "ami_id" {
  value       = data.aws_ami.joindevops.id
} */

output "default_vpc_id" {
    value = data.aws_vpc.default.id
}

