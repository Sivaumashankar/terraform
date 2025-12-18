resource "aws_security_group" "day2_resource" {
    name="sgday2name"
    description="sgday2 for ec2 des"
    ingress{
        from_port=22
        to_port=22
        protocol="tcp"
        cidr_blocks=["0.0.0.0/0"]
    }
    egress{
        from_port=0
        to_port=0
        protocol="-1"
        cidr_blocks=["0.0.0.0/0"]
    }
    tags={
        name="sgday2 tag"
    }
  
}