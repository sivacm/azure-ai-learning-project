
#!/usr/bin/env bash

#set -euo pipefail

# ==========================================
# Terraform Remote Backend Configuration
# ==========================================

STATE_RG="rg-tfstate-ai"
STATE_SA="sttfstate$(date +%s)"
STATE_CONTAINER="tfstate"
STATE_KEY="dev.terraform.tfstate"
LOCATION="eastus"

# Step 1: Verify Azure login

echo "Checking Azure authentication..."

az account show --output table

# Step 2: Create Resource Group

echo "Creating resource group..."

az group create \
  --name "$STATE_RG" \
  --location "$LOCATION" \
  --output none

# Step 3: Create Storage Account

echo "Creating storage account..."

az storage account create \
  --name "$STATE_SA" \
  --resource-group "$STATE_RG" \
  --location "$LOCATION" \
  --sku Standard_LRS \
  --kind StorageV2 \
  --allow-blob-public-access false \
  --min-tls-version TLS1_2 \
  --https-only true \
  --output none

# Step 4: Retrieve Storage Account Key
# LAB ONLY: Contributor access does not
# allow us to create RBAC role assignments.

export ARM_ACCESS_KEY=$(az storage account keys list \
  --resource-group "$STATE_RG" \
  --account-name "$STATE_SA" \
  --query "[0].value" \
  --output tsv)

# Verify key without displaying it

if [ -z "$ARM_ACCESS_KEY" ]; then
  echo "ERROR: Unable to retrieve storage key"
  return 1 2>/dev/null || exit 1
fi

echo "Storage key configured successfully"

# Step 5: Create Blob Container

echo "Creating Terraform state container..."

az storage container create \
  --name "$STATE_CONTAINER" \
  --account-name "$STATE_SA" \
  --account-key "$ARM_ACCESS_KEY" \
  --public-access off \
  --output none

# Step 6: Enable State File Protection

az storage account blob-service-properties update \
  --resource-group "$STATE_RG" \
  --account-name "$STATE_SA" \
  --enable-versioning true \
  --enable-delete-retention true \
  --delete-retention-days 7 \
  --output none

# Step 7: Generate backend.tf

cat > backend.tf <<EOF
terraform {
  backend "azurerm" {
    resource_group_name  = "$STATE_RG"
    storage_account_name = "$STATE_SA"
    container_name       = "$STATE_CONTAINER"
    key                  = "$STATE_KEY"
  }
}
EOF

# Step 8: Display Configuration

echo "========================================"
echo "Terraform Backend Created Successfully"
echo "========================================"
echo "Resource Group  : $STATE_RG"
echo "Storage Account : $STATE_SA"
echo "Container       : $STATE_CONTAINER"
echo "State File      : $STATE_KEY"
echo "========================================"
echo "Next command: terraform init"

