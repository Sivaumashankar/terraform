resource "aws_instance" "expense" {
    ami = "ami-09c813fb71547fc4f"
    instance_type = "t3.micro"
    vpc_security_group_ids = [ aws_security_group.allow-this.id ]
    tags = {
      description="instance des"
      Name="expense instance"
    }
  
}

resource "aws_security_group" "allow-this" {
    name = "allow-this"
    description = " Allow TLS inbound traffic and all outbound traffic"
  # ... other configuration ...
   ingress {
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name = "allow_tls"
  }
}