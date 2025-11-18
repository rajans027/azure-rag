variable "prefix" {
  description = "Naming prefix for resources"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group"
  type        = string
}

variable "app_subnet_id" {
  description = "The ID of the subnet delegated to the App Service"
  type        = string
}

variable "openai_endpoint" {
  description = "The HTTPS endpoint URL for the OpenAI service"
  type        = string
}

variable "search_endpoint" {
  description = "The HTTPS endpoint URL for the AI Search service"
  type        = string
}

variable "openai_deployment_name" {
  description = "The name of the deployed LLM model (e.g., gpt-35-turbo) needed by the application."
  type        = string
}