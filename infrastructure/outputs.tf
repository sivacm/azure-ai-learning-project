output "resource_group_name" {
  value = azurerm_resource_group.main.name
}

output "aks_cluster_name" {
  value = module.aks.aks_name
}

output "acr_name" {
  value = module.acr.acr_name
}

output "acr_login_server" {
  value = module.acr.login_server
}

output "key_vault_name" {
  value = module.keyvault.key_vault_name
}

output "key_vault_uri" {
  value = module.keyvault.key_vault_uri
}

output "storage_account_name" {
  value = module.storage.storage_account_name
}

output "document_container" {
  value = module.storage.container_name
}

output "log_analytics_workspace_id" {
  value = module.monitoring.workspace_id
}

output "aks_oidc_issuer_url" {
  value = module.aks.oidc_issuer_url
}