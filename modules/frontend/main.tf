resource "azurerm_service_plan" "plan" {
  name                = "${var.prefix}-plan"
  location            = var.location
  resource_group_name = var.resource_group_name
  os_type             = "Linux"
  sku_name            = "B1"
}

resource "azurerm_linux_web_app" "app" {
  name                = "${var.prefix}-app-frontend"
  location            = var.location
  resource_group_name = var.resource_group_name
  service_plan_id     = azurerm_service_plan.plan.id

  # Connect App to VNet to reach Private Endpoints
  virtual_network_subnet_id = var.app_subnet_id

  site_config {
    application_stack {
      python_version = "3.10"
    }
  }

  identity {
    type = "SystemAssigned"
  }

  app_settings = {
    "AZURE_OPENAI_ENDPOINT" = var.openai_endpoint
    "AZURE_SEARCH_ENDPOINT" = var.search_endpoint
    "SCM_DO_BUILD_DURING_DEPLOYMENT" = "true"
    "AZURE_OPENAI_DEPLOYMENT_NAME" = var.openai_deployment_name
  }
}

