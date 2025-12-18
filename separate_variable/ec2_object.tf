resource "aws_instance" "day2" {
    ami = var.ami
    instance_type = var.instance_type
    vpc_security_group_ids = [ aws_security_group.day2_resource.id ]
    tags = var.ec2_tags

  
}