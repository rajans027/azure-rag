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

variable "endpoint_subnet_id" {
  description = "The ID of the subnet where Private Endpoints will be created"
  type        = string
}

variable "openai_dns_zone_id" {
  description = "ID of the Private DNS Zone for OpenAI"
  type        = string
}

variable "search_dns_zone_id" {
  description = "ID of the Private DNS Zone for AI Search"
  type        = string
}
variable "openai_deployment_name" {
  description = "The name to give the deployed model (e.g., gpt-35-turbo)."
  type        = string
}

variable "openai_model_name" {
  description = "The name of the model to deploy (e.g., gpt-35-turbo)."
  type        = string
}