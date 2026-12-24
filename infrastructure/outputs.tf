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
# Azure OpenAI outputs

output "openai_account_name" {
  value = try(
    module.openai[0].account_name,
    null
  )
}

output "openai_account_id" {
  value = try(
    module.openai[0].account_id,
    null
  )
}

output "openai_endpoint" {
  value = try(
    module.openai[0].endpoint,
    null
  )
}

output "chat_deployment_name" {
  value = try(
    module.openai[0].chat_deployment_name,
    null
  )
}

output "embedding_deployment_name" {
  value = try(
    module.openai[0].embedding_deployment_name,
    null
  )
}

# Azure AI Search outputs

output "search_service_name" {
  value = try(
    module.ai_search[0].search_name,
    null
  )
}

output "search_service_id" {
  value = try(
    module.ai_search[0].search_id,
    null
  )
}

output "search_endpoint" {
  value = try(
    module.ai_search[0].search_endpoint,
    null
  )
}
