resource "aws_instance" "expense" {
    count = length(var.instances)
    ami = "ami-09c813fb71547fc4f"
    instance_type = "t3.micro"
    vpc_security_group_ids = [ aws_security_group.expense_sg.id ]
    tags = merge(
         var.common_tags,{
            Name = "${var.project}-${var.environment}-${var.instances[count.index]}"

         }
    )
    
  
}

resource "aws_security_group" "expense_sg" {
    name="${var.project}-${var.environment}"
    description = "normal"
    ingress {
        from_port=22
        to_port=22
        protocol="tcp"
        cidr_blocks=["0.0.0.0/0"]
    }
    egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name=  "${var.project}-${var.environment}"
  }
  
}
#terraform init -reconfigure -backend-config="dev/backend.hcl"
#terraform apply -var-file="dev/dev.tfvars"

#terraform init -reconfigure -backend-config="prod/backend.hcl"
#terraform apply -var-file="prod/prod.tfvars"
