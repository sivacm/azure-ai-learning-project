resource "azurerm_search_service" "main" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location

  sku             = var.sku
  replica_count   = var.replica_count
  partition_count = var.partition_count

  local_authentication_enabled = (
    var.enable_local_auth
  )

  public_network_access_enabled = (
    var.public_network_access_enabled
  )

  identity {
    type = "SystemAssigned"
  }

  tags = var.tags

  # LAB:
  # Basic SKU.
  # One replica and one partition.
  # API key authentication.

  # ENTERPRISE:
  # Select SKU based on index size,
  # query throughput and vector capacity.
  #
  # Multiple replicas for availability.
  # Multiple partitions for storage capacity.
  #
  # Disable public access after configuring
  # private endpoints and DNS.
  #
  # Use Entra ID authentication.
  # Configure monitoring and query alerts.
}
