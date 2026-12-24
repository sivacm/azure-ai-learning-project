output "account_id" {
  description = "Azure OpenAI resource ID"
  value       = azurerm_cognitive_account.main.id
}

output "account_name" {
  value = azurerm_cognitive_account.main.name
}

output "endpoint" {
  value = azurerm_cognitive_account.main.endpoint
}

output "principal_id" {
  value = (
    azurerm_cognitive_account.main
    .identity[0].principal_id
  )
}

output "chat_deployment_name" {
  value = azurerm_cognitive_deployment.chat.name
}

output "embedding_deployment_name" {
  value = try(
    azurerm_cognitive_deployment.embedding[0].name,
    null
  )
}

# ENTERPRISE:
# Never expose API keys through Terraform outputs.
# Use managed identities wherever possible.
