 
module "ec2" {
    source = "../module_ec2"
    sg_id  ="sg-0a983d8fdd4581edb"
  
}

output "public_ip" {
   value =  module.ec2.public_ip
}