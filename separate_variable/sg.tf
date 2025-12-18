resource "aws_security_group" "day2_resource" {
    name="sgday2name"
    description="sgday2 for ec2 des"
    ingress{
        from_port = var.from_port
        to_port = var.to_port
        protocol = var.protocol
        cidr_blocks = var.cidr_blocks
    }
    egress{
        from_port=0
        to_port=0
        protocol="-1"
        cidr_blocks=["0.0.0.0/0"]
    }
    tags=var.sg_tag
  
}