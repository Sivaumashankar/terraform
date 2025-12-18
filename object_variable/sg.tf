resource "aws_security_group" "day2_resource" {
    name="sgday2name"
    description="sgday2 for ec2 des"
    ingress{
        from_port=var.ingress.from_port
        to_port=var.ingress.to_port
        protocol=var.ingress.protocol
        cidr_blocks=var.ingress.cidr_blocks
    }
    egress{
        from_port=0
        to_port=0
        protocol="-1"
        cidr_blocks=["0.0.0.0/0"]
    }
    tags=var.object_sg_tag
  
}