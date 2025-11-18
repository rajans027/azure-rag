# variables.tf (ROOT DIRECTORY)

variable "project_name" {
  default = "ai-foundry-demo"
}

variable "environment" {
  default = "dev"
}

variable "location" {
  default = "eastus"
}

# --- State Backend Variables (Set in terraform.tfvars) ---
variable "subscription_id" {
  description = "The Azure subscription ID for deployment."
  type        = string
}

variable "tfstate_rg_name" {
  description = "Resource Group where the Terraform state is stored."
  type        = string
}

variable "tfstate_account_name" {
  description = "Storage Account name for the Terraform state."
  type        = string
}

variable "tfstate_container_name" {
  description = "Container name within the state Storage Account."
  type        = string
}

# --- AI Configuration Variables (Set in terraform.tfvars) ---
variable "openai_deployment_name" {
  description = "The name to give the deployed model (e.g., gpt-35-turbo)."
  type        = string
}

variable "openai_model_name" {
  description = "The name of the model to deploy (e.g., gpt-35-turbo)."
  type        = string
}