# azure-ai-learning-project
Configure Terraform remote state
Before executing the main Terraform configuration, create a separate storage account for storing Terraform state.

The following commands use a Bash terminal.

STATE_RG="rg-tfstate-ai"
STATE_SA="sttfstate$(date +%s)"
LOCATION="eastus"

az group create \
  --name "$STATE_RG" \
  --location "$LOCATION"

az storage account create \
  --name "$STATE_SA" \
  --resource-group "$STATE_RG" \
  --location "$LOCATION" \
  --sku Standard_LRS \
  --allow-blob-public-access false \
  --min-tls-version TLS1_2

  Assign storage data access to your lab identity if permitted.
  USER_ID=$(az ad signed-in-user show --query id -o tsv)

STORAGE_ID=$(az storage account show \
  --name "$STATE_SA" \
  --resource-group "$STATE_RG" \
  --query id -o tsv)

az role assignment create \
  --assignee-object-id "$USER_ID" \
  --assignee-principal-type User \
  --role "Storage Blob Data Contributor" \
  --scope "$STORAGE_ID"

  After the role assignment propagates:
  az storage container create \
  --name tfstate \
  --account-name "$STATE_SA" \
  --auth-mode login

echo "$STATE_SA"

File — backend.tf
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate-ai"
    storage_account_name = "REPLACE_WITH_STATE_STORAGE_NAME"
    container_name       = "tfstate"
    key                  = "enterprise-ai/dev.tfstate"
    use_azuread_auth     = true
  }
}

Replace the storage account name with the output from the previous command.

Azure Blob Storage provides state persistence and blob lease-based state locking.

Execute Terraform
Navigate to the infrastructure folder.
cd enterprise-ai-platform/infrastructure


1
Initialize Terraform
terraform init


Downloads providers and initializes remote state.


2
Format the code
terraform fmt -recursive




3
Validate the configuration
terraform validate


Expected: Success! The configuration is valid.


4
Generate the execution plan
terraform plan -out=tfplan
terraform show tfplan


Review resource creation, region, VM size and subscription before proceeding.


5
Provision infrastructure
terraform apply tfplan




6
Check outputs
terraform output

Validate the Azure infrastructure
Check all provisioned resources
az resource list \
  --resource-group rg-ent-ai-dev \
  --output table


Connect to AKS
az aks get-credentials \
  --resource-group rg-ent-ai-dev \
  --name aks-ent-ai-dev


kubectl get nodes
kubectl get pods -A
kubectl get namespaces


Expected node status:
NAME                 STATUS   ROLES    AGE
aks-system-xxxx      Ready    <none>   5m


Validate ACR connectivity
ACR_NAME=$(terraform output -raw acr_name)

az aks check-acr \
  --resource-group rg-ent-ai-dev \
  --name aks-ent-ai-dev \
  --acr "$ACR_NAME.azurecr.io"

  Deploy a sample application
Deploy NGINX to validate that Kubernetes is working.
kubectl create deployment nginx \
  --image=nginx:alpine


kubectl expose deployment nginx \
  --port=80 \
  --type=ClusterIP


kubectl rollout status deployment/nginx
kubectl get pods
kubectl get svc


Test the application using port forwarding.
kubectl port-forward svc/nginx 8080:80


Open http://localhost:8080 in your browser if the terminal is running locally. For a remote lab terminal, use its port-forwarding feature if available.


Once you see the NGINX welcome page, your basic Kubernetes application deployment is successful.

Cleanup commands
Remove the sample application when testing is complete.
kubectl delete service nginx
kubectl delete deployment nginx

Environment-specific remote state
Update your root backend.tf:
terraform {
  backend "azurerm" {}
}


environments/dev/backend.hcl
resource_group_name  = "rg-tfstate-ai"
storage_account_name = "YOUR_STATE_STORAGE_ACCOUNT"
container_name       = "tfstate"
key                  = "enterprise-ai/dev.tfstate"
use_azuread_auth     = true


For QA and PROD, use the same configuration but change the state key.
Environment	State key
DEV	enterprise-ai/dev.tfstate
QA	enterprise-ai/qa.tfstate
PROD	enterprise-ai/prod.tfstate
This keeps each environment's infrastructure state separate.
5. Execute DEV environment
From the root infrastructure folder:
terraform init \
  -reconfigure \
  -backend-config=environments/dev/backend.hcl


terraform fmt -recursive
terraform validate


terraform plan \
  -var-file=environments/dev/terraform.tfvars \
  -out=dev.tfplan


terraform apply dev.tfplan

Next execution steps
Once Terraform validation is successful and your remote storage backend is created, execute:
az account show -o table

export ARM_SUBSCRIPTION_ID=$(az account show --query id -o tsv)

export TF_VAR_subscription_id=$ARM_SUBSCRIPTION_ID


terraform init \
  -reconfigure \
  -backend-config=environments/dev/backend.hcl


terraform plan \
  -var-file=environments/dev/terraform.tfvars \
  -out=dev.tfplan


Do not execute terraform apply yet. First, confirm the Terraform validation and plan are successful.

Your immediate next step is to run terraform init -backend=false and terraform validate from the infrastructure folder and share the output.
