variable "project" {
    default = "expense"
  
}
variable "environment" {
  
}
variable "instances" {
    default = ["mysql", "backend", "frontend"]
}
variable "zone_id" {
    default =  "Z05550631ZHGA1UQH8PHN"
}

variable "domain_name" {
    default = "kundetisiva.online"
}

variable "common_tags" {
    type = map
    default = {
        Project = "expense"
        Terraform = "true"
    }
}
/* variable "profile" {
    
} */