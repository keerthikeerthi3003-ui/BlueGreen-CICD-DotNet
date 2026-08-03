variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
  sensitive   = true
}

variable "location" {
  description = "Azure region for all resources"
  type        = string
  default     = "Canada Central"
}

variable "dev_resource_group_name" {
  description = "Development resource group name"
  type        = string
  default     = "RG-DotNet-Dev"
}

variable "staging_resource_group_name" {
  description = "Staging resource group name"
  type        = string
  default     = "RG-DotNet-Staging"
}

variable "prod_resource_group_name" {
  description = "Production resource group name"
  type        = string
  default     = "RG-DotNet-Prod"
}

variable "dev_app_service_plan_name" {
  description = "Development App Service Plan name"
  type        = string
  default     = "ASP-DotNet-Dev"
}

variable "staging_app_service_plan_name" {
  description = "Staging App Service Plan name"
  type        = string
  default     = "ASP-DotNet-Staging"
}

variable "prod_app_service_plan_name" {
  description = "Production App Service Plan name"
  type        = string
  default     = "ASP-DotNet-Prod"
}

variable "dev_app_name" {
  description = "Development App Service name"
  type        = string
}

variable "staging_app_name" {
  description = "Staging App Service name"
  type        = string
}

variable "prod_app_name" {
  description = "Production App Service name"
  type        = string
}

variable "green_slot_name" {
  description = "Production green deployment slot name"
  type        = string
  default     = "green"
}