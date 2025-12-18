resource "aws_instance" "variable" {
    ami = "ami-09c813fb71547fc4f"
    instance_type = "t3.micro"
    vpc_security_group_ids = [ data.aws_security_group.default.id ]
       # vpc_security_group_ids = [ aws_security_group.day2_resource.id ]

    tags = {
      Name= "ec2name"
      Purpose="ec2 desc"
    }

  
}