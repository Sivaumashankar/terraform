variable "instance" {
    default = ["sql","backend" ,"frontend"]
  
}
variable "zone_id" {
    default = "Z05550631ZHGA1UQH8PHN"
  
}
variable "domain_name" {
    default = "kundetisiva.online"
  
}
variable "common_tags" {
    type = map(string)
    default = {
        project="expense"
        environment="dev"

    }
  
}