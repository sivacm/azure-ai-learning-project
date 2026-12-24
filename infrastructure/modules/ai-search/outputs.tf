output "search_id" {
  value = azurerm_search_service.main.id
}

output "search_name" {
  value = azurerm_search_service.main.name
}

output "search_endpoint" {
  value = "https://${azurerm_search_service.main.name}.search.windows.net"
}

output "principal_id" {
  value = (
    azurerm_search_service.main
    .identity[0].principal_id
  )
}
