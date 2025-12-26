 resource "aws_instance" "example" { 
      ami           = "ami-09c813fb71547fc4f"
      vpc_security_group_ids = [aws_security_group.allow-this.id]
  instance_type = "t3.micro"

  tags = {
    Name = "HelloWorld"
    Purpose = "terraform-practice"
  }
 }

resource "aws_security_group" "allow-this" {
    name = "allow-this"
    description = " Allow TLS inbound traffic and all outbound traffic"
  # ... other configuration ...

    dynamic "ingress"{ # # Terraform will give you a keyword with the block name. You can iterate using ingress. 

         #here dyanmic is used becuase i want to repeat this block aa block repeat avalo dani mundhu dynamic mention chaeli
    for_each = var.ingress_port # dani loop chaedaniki foreach use chestham where keyvalue pair 
    content { # aacontent repeat avalo daniki content ani pettali so inthis block ee content repeat ga itertaet avudhi

     from_port   = ingress.value["from_port"] #In Terraform maps / objects:
/* Keys must be strings
You must use quotes OR dot notation */
      to_port     = ingress.value["to_port"]
      protocol    = ingress.value["protocol"]
      cidr_blocks = ingress.value["cidr_blocks"]
    }#so terraform run chaegane terraform see dynamic and thinks i have to repeat this block aa block repeat chaedaniki foreach use chestham ansible lo iertae ki item ela use chesthamo ikkada itterate ki block name use chesthundhi terraform ala isthundhi  . so u can itertae with bloack name like ingress.value so mana dagara ingressport ane list (var)undhi aa list lo blocks unaie so loop chesinappudu ingress.value loki first block value names vasthaie ala one by one comes so ala content lo unna vatiki one by one vasthie. so basic ga idhi looping but block looping
    
  }
   
/*   ingress {
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    cidr_blocks = ["0.0.0.0/0"] #instead of this hardcode we use dyanmic bloavk where we store this hardcode in var and we call through dynamicblock using foreach fo iterations
  }
  ingress {
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  } */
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