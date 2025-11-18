# modules/networking/outputs.tf

output "vnet_id" {
  description = "The ID of the primary Virtual Network"
  value       = azurerm_virtual_network.vnet.id
}

output "app_subnet_id" {
  description = "The ID of the subnet delegated to the App Service"
  value       = azurerm_subnet.app_subnet.id
}

output "endpoint_subnet_id" {
  description = "The ID of the subnet designated for Private Endpoints"
  value       = azurerm_subnet.endpoint_subnet.id
}

output "openai_dns_zone_id" {
  description = "ID of the Private DNS Zone for OpenAI linkage"
  value       = azurerm_private_dns_zone.openai.id
}

output "search_dns_zone_id" {
  description = "ID of the Private DNS Zone for AI Search linkage"
  value       = azurerm_private_dns_zone.search.id
}