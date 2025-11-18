# providers.tf (ROOT DIRECTORY)

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }

  # Azure Remote State Backend (Required for collaborative/CI/CD deployment)
  backend "azurerm" {
    resource_group_name  = var.tfstate_rg_name
    storage_account_name = var.tfstate_account_name
    container_name       = var.tfstate_container_name
    key                  = "ai-secure-rag-${var.environment}.tfstate"
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}