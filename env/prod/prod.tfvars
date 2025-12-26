environment= "prod"
instances=["mysql-prod", "backend-prod", "fronend-prod"]
#terraform init -reconfigure -backend-config="prod/backend.hcl"
#terraform apply -var-file="prod/prod.tfvars"
