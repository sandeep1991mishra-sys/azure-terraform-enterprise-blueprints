output "id" {
  description = "Resource ID of the Windows Function App"
  value       = azurerm_windows_function_app.this.id
}

output "name" {
  description = "Name of the Windows Function App"
  value       = azurerm_windows_function_app.this.name
}

output "default_hostname" {
  description = "Default hostname of the Windows Function App"
  value       = azurerm_windows_function_app.this.default_hostname
}

output "outbound_ip_addresses" {
  description = "Comma-separated outbound IP addresses of the Function App"
  value       = azurerm_windows_function_app.this.outbound_ip_addresses
}

output "possible_outbound_ip_addresses" {
  description = "Comma-separated possible outbound IP addresses of the Function App"
  value       = azurerm_windows_function_app.this.possible_outbound_ip_addresses
}

output "system_assigned_principal_id" {
  description = "System-assigned Managed Identity Principal ID for the Function App (if enabled)"
  value       = local.has_system_identity ? azurerm_windows_function_app.this.identity[0].principal_id : null
}

output "slot_id" {
  description = "Resource ID of the deployment slot (if enabled)"
  value       = var.enable_staging_slot ? azurerm_windows_function_app_slot.this[0].id : null
}

output "slot_name" {
  description = "Name of the deployment slot (if enabled)"
  value       = var.enable_staging_slot ? azurerm_windows_function_app_slot.this[0].name : null
}

output "slot_default_hostname" {
  description = "Default hostname of the deployment slot (if enabled)"
  value       = var.enable_staging_slot ? azurerm_windows_function_app_slot.this[0].default_hostname : null
}

output "slot_system_assigned_principal_id" {
  description = "System-assigned Managed Identity Principal ID for the deployment slot (if enabled)"
  value       = var.enable_staging_slot && local.has_system_identity ? azurerm_windows_function_app_slot.this[0].identity[0].principal_id : null
}