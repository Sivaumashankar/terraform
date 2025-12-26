variable "instance_type" {
    default = {
        dev = "t3.micro"
        prod = "t3.small"
    }
}
#lookup lo manam map and key istham  ikkada map vachi above varibale and key vachi terraform.workspace it gives current workspace like dev prod qa etc for example it says prod then it check with prod in map if it is there it create instance which given in prod 
# Default value ivvali 👇

# instance_type = lookup(var.instance_type, terraform.workspace, "t3.micro"