# modules/frontend/outputs.tf

output "principal_id" {
  description = "The Principal ID of the App Service's System Assigned Managed Identity (used for RBAC)"
  value       = azurerm_linux_web_app.app.identity[0].principal_id
}

output "default_hostname" {
  description = "The default public URL of the deployed App Service"
  value       = azurerm_linux_web_app.app.default_hostname
}