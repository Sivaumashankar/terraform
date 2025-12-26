environment= "dev"
instances=["mysql-dev", "backend-dev", "fronend-dev"]
# terraform apply -var-file="dev/dev.tfvars"
# terraform init -reconfigure -backend-config="dev/backend.hcl"

/* 1️⃣ env folder lo undu
cd G:\bank\terraform\env

2️⃣ DEV backend select cheyyi
terraform init -reconfigure -backend-config="dev/backend.hcl"

3️⃣ DEV infra destroy cheyyi
terraform destroy -var-file="dev/dev.tfvars"


👉 DEV lo create chesina 3 servers + SG + R53 (if any) destroy avuthayi */




/* 🔹 INIT – DEV
terraform init -reconfigure -backend-config=dev/backend.hcl

🔹 APPLY – DEV
terraform apply -var-file=dev/dev.tfvars

🔹 INIT – PROD
terraform init -reconfigure -backend-config=prod/backend.hcl

🔹 APPLY – PROD
terraform apply -var-file=prod/prod.tfvars

🔥 DESTROY – DEV
terraform init -reconfigure -backend-config=dev/backend.hcl
terraform destroy -var-file=dev/dev.tfvars

🔥 DESTROY – PROD
terraform init -reconfigure -backend-config=prod/backend.hcl
terraform destroy -var-file=prod/prod.tfvars

🔍 PLAN (optional)
terraform plan -var-file=dev/dev.tfvars
terraform plan -var-file=prod/prod.tfvars

✅ IMPORTANT DIFFERENCE (remember)

Bash → no quotes needed

PowerShell → quotes mandatory sometimes */
