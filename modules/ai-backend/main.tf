# modules/ai-backend/main.tf

# 1. Azure OpenAI Cognitive Services Account
resource "azurerm_cognitive_account" "openai" {
  name                          = "${var.prefix}-openai"
  location                      = var.location
  resource_group_name           = var.resource_group_name
  kind                          = "OpenAI"
  sku_name                      = "S0"
  # Security Best Practice: Disable public access
  public_network_access_enabled = false
}

# 2. Azure OpenAI Model Deployment (The runnable LLM)
resource "azurerm_cognitive_deployment" "model_deployment" {
  name                 = var.openai_deployment_name
  cognitive_account_id = azurerm_cognitive_account.openai.id
  

  model {
    format  = "OpenAI"
    name    = var.openai_model_name
    version = "1"
  }
  
  sku {
    name     = "Standard"
    capacity = 1 # Tokens-per-Minute unit (TPM)
  }
}

# 3. Azure AI Search Service
resource "azurerm_search_service" "search" {
  name                          = "${var.prefix}-search"
  resource_group_name           = var.resource_group_name
  location                      = var.location
  sku                           = "standard"
  # Security Best Practice: Disable public access
  public_network_access_enabled = false
}

# 4. Private Endpoint for OpenAI
resource "azurerm_private_endpoint" "openai_pe" {
  name                = "${var.prefix}-openai-pe"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.endpoint_subnet_id

  private_service_connection {
    name                           = "openai-connection"
    private_connection_resource_id = azurerm_cognitive_account.openai.id
    is_manual_connection           = false
    subresource_names              = ["account"]
  }

  private_dns_zone_group {
    name                 = "default"
    private_dns_zone_ids = [var.openai_dns_zone_id]
  }
}

# 5. Private Endpoint for Search
resource "azurerm_private_endpoint" "search_pe" {
  name                = "${var.prefix}-search-pe"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.endpoint_subnet_id

  private_service_connection {
    name                           = "search-connection"
    private_connection_resource_id = azurerm_search_service.search.id
    is_manual_connection           = false
    subresource_names              = ["searchService"]
  }

  private_dns_zone_group {
    name                 = "default"
    private_dns_zone_ids = [var.search_dns_zone_id]
  }
}