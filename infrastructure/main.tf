data "azurerm_client_config" "current" {}

resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

locals {
  prefix = "${var.project_name}-${var.environment}"

  unique_name = "${replace(local.prefix, "-", "")}${random_string.suffix.result}"

  tags = {
    Project     = "Enterprise AI Platform"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "azurerm_resource_group" "main" {
  name     = "rg-${local.prefix}"
  location = var.location
  tags     = local.tags
}

module "network" {
  source = "./modules/network"

  name                = local.prefix
  resource_group_name = azurerm_resource_group.main.name
  location            = var.location
}

module "acr" {
  source = "./modules/acr"

  name                = "acr${local.unique_name}"
  resource_group_name = azurerm_resource_group.main.name
  location            = var.location
}

module "monitoring" {
  source = "./modules/monitoring"

  name                = local.prefix
  resource_group_name = azurerm_resource_group.main.name
  location            = var.location
}

module "aks" {
  source = "./modules/aks"

  name                = local.prefix
  resource_group_name = azurerm_resource_group.main.name
  location            = var.location
  subnet_id           = module.network.aks_subnet_id
  workspace_id        = module.monitoring.workspace_id
  node_count          = var.node_count
  vm_size             = var.vm_size
}

module "keyvault" {
  source = "./modules/keyvault"

  name                = "kv-${local.unique_name}"
  resource_group_name = azurerm_resource_group.main.name
  location            = var.location
  tenant_id           = data.azurerm_client_config.current.tenant_id
}

module "storage" {
  source = "./modules/storage"

  name                = "st${local.unique_name}"
  resource_group_name = azurerm_resource_group.main.name
  location            = var.location
}

#resource "azurerm_role_assignment" "aks_acr" {
#  scope                = module.acr.acr_id
#  role_definition_name = "AcrPull"
#  principal_id         = module.aks.kubelet_identity_id

#  skip_service_principal_aad_check = true
#}
