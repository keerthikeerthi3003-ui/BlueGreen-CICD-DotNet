output "development_app_url" {
  description = "Development App Service URL"
  value       = "https://${azurerm_linux_web_app.dev_app.default_hostname}"
}

output "staging_app_url" {
  description = "Staging App Service URL"
  value       = "https://${azurerm_linux_web_app.staging_app.default_hostname}"
}

output "production_app_url" {
  description = "Production App Service URL"
  value       = "https://${azurerm_linux_web_app.prod_app.default_hostname}"
}

output "green_slot_url" {
  description = "Production Green deployment slot URL"
  value       = "https://${azurerm_linux_web_app_slot.green_slot.default_hostname}"
}

output "development_resource_group" {
  value = azurerm_resource_group.dev_rg.name
}

output "staging_resource_group" {
  value = azurerm_resource_group.staging_rg.name
}

output "production_resource_group" {
  value = azurerm_resource_group.prod_rg.name
}