variable "instance_type" {
    type = map
    default = {
        sql="t3.small"
        backend="t3.micro"
        frontend="t3.micro"
    }
  
}
variable "domain_name" {
    default = "kundetisiva.online"
  
}
variable "zone_id" {
    default = "Z05550631ZHGA1UQH8PHN"
  
}