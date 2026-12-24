resource "azurerm_cognitive_account" "main" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location

  kind     = "OpenAI"
  sku_name = "S0"

  custom_subdomain_name = var.name

  local_auth_enabled = var.enable_local_auth

  public_network_access_enabled = (
    var.public_network_access_enabled
  )

  identity {
    type = "SystemAssigned"
  }

  tags = var.tags

  # LAB:
  # API key authentication is enabled.
  # Public network access is enabled.

  # ENTERPRISE:
  # Disable API key authentication.
  # Disable public network access.
  # Configure private endpoint and private DNS.
  # Application uses AKS Workload Identity.
  # Configure diagnostic settings and alerts.
}

# Chat model deployment

resource "azurerm_cognitive_deployment" "chat" {
  name                 = var.chat_model_name
  cognitive_account_id = azurerm_cognitive_account.main.id

  model {
    format  = "OpenAI"
    name    = var.chat_model_name
    version = var.chat_model_version
  }

  sku {
    name     = var.chat_deployment_sku
    capacity = var.chat_capacity
  }

  # LAB:
  # Minimum capacity to practise API calls.

  # ENTERPRISE:
  # Capacity based on concurrent users,
  # tokens per request and peak traffic.
  # Choose deployment type based on
  # data residency and latency requirements.
}

# Embedding model deployment

resource "azurerm_cognitive_deployment" "embedding" {
  count = var.enable_embeddings ? 1 : 0

  name                 = var.embedding_model_name
  cognitive_account_id = azurerm_cognitive_account.main.id

  model {
    format  = "OpenAI"
    name    = var.embedding_model_name
    version = var.embedding_model_version
  }

  sku {
    name     = var.embedding_deployment_sku
    capacity = var.embedding_capacity
  }

  depends_on = [
    azurerm_cognitive_deployment.chat
  ]

  # ENTERPRISE:
  # Embedding capacity depends on document
  # ingestion volume and search traffic.
  #
  # Changing embedding models may require
  # regenerating vectors and rebuilding indexes.
}
