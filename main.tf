# main.tf (ROOT DIRECTORY)

# 1. NETWORKING MODULE CALL
# Builds VNet, Subnets, and Private DNS Zones.
module "networking" {
  source              = "./modules/networking"
  prefix              = "${var.project_name}-${var.environment}"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}

# 2. AI BACKEND MODULE CALL
# Builds OpenAI, AI Search, Private Endpoints, and the LLM deployment.
module "ai_backend" {
  source                = "./modules/ai-backend"
  prefix                = "${var.project_name}-${var.environment}"
  location              = azurerm_resource_group.rg.location
  resource_group_name   = azurerm_resource_group.rg.name
  
  # Inputs from Networking Module (Security Context)
  endpoint_subnet_id    = module.networking.endpoint_subnet_id
  openai_dns_zone_id    = module.networking.openai_dns_zone_id
  search_dns_zone_id    = module.networking.search_dns_zone_id
  
  # Inputs from Root Variables (AI Configuration)
  openai_deployment_name = var.openai_deployment_name
  openai_model_name     = var.openai_model_name
}

# 3. FRONTEND MODULE CALL
# Builds the App Service, configures VNet Integration, and sets App Settings.
module "frontend" {
  source              = "./modules/frontend"
  prefix              = "${var.project_name}-${var.environment}"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  
  # Input from Networking Module (VNet Integration)
  app_subnet_id       = module.networking.app_subnet_id
  
  # Inputs from AI Backend Module (App Settings)
  openai_endpoint     = module.ai_backend.openai_endpoint
  search_endpoint     = module.ai_backend.search_endpoint
  openai_deployment_name = var.openai_deployment_name # Passed to frontend app settings
}

# --- 4. RBAC ASSIGNMENTS (The "Glue" for Managed Identity) ---

# Allow App Service to talk to OpenAI (Cognitive Services OpenAI User)
resource "azurerm_role_assignment" "app_to_openai" {
  scope                = module.ai_backend.openai_id
  role_definition_name = "Cognitive Services OpenAI User"
  principal_id         = module.frontend.principal_id
}

# Allow App Service to talk to Search (Search Index Data Contributor)
resource "azurerm_role_assignment" "app_to_search" {
  scope                = module.ai_backend.search_id
  role_definition_name = "Search Index Data Contributor"
  principal_id         = module.frontend.principal_id
}

# Allow App Service to read documents from Application Storage
resource "azurerm_role_assignment" "app_to_storage" {
  scope                = azurerm_storage_account.app_storage.id
  role_definition_name = "Storage Blob Data Reader"
  principal_id         = module.frontend.principal_id
}