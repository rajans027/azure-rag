# modules/ai-backend/outputs.tf

output "openai_endpoint" {
  description = "The HTTP endpoint for the OpenAI service"
  value       = azurerm_cognitive_account.openai.endpoint
}

output "openai_id" {
  description = "The ID of the OpenAI account (used for RBAC assignment)"
  value       = azurerm_cognitive_account.openai.id
}

output "search_endpoint" {
  description = "The HTTPS endpoint URL for the AI Search service"
  value       = "https://${azurerm_search_service.search.name}.search.windows.net"
}

output "search_id" {
  description = "The ID of the AI Search service (used for RBAC assignment)"
  value       = azurerm_search_service.search.id
}

output "openai_deployment_name" {
  description = "The name of the deployed LLM model, needed by the app."
  value       = azurerm_cognitive_deployment.model_deployment.name
}