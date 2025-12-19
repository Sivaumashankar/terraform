#instance_type = "t3.small"  #commandline lo pass chaeli ante terraform plan -var "instance_type=t3.large"
#$env:TF_VAR_instance_type="t3.xlarge" powershell
#export TF_VAR_instance_type="t3.xlarge" bash terraform plan run then
# why i comment terrform.tfvars variable to run env var because first prefrence is cmd var after then it checks in terrform.tfvars file if the var availabe it uses that if not aviallable then uses env variable
#Remove-Item Env:TF_VAR_instance_type
#bash inplace export use unset 
#cmd tfvars env default prompt