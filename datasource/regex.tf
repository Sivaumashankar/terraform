data "aws_ami" "join" {
  #most_recent      = true
  executable_users = ["self"] #this code not work we must speicfy onwer id or else if someone in future created ami with same name it picks wrong one 

  name_regex = "^RHEL-9-DevOps-Practice"

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}


