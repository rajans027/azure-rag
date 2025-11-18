# storage.tf (ROOT DIRECTORY)

resource "azurerm_resource_group" "rg" {
  name     = "rg-${var.project_name}-${var.environment}"
  location = var.location
}

# Application Storage Account (Holds the documents for RAG)
resource "azurerm_storage_account" "app_storage" {
  name                     = "ai${var.project_name}${var.environment}data"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  
  min_tls_version          = "TLS1_2"
  
  # Security Best Practice: Public access disabled; accessed via Managed Identity/RBAC
  public_network_access_enabled = false
}