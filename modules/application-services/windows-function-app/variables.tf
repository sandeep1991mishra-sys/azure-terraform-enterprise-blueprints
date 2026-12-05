variable "function_app_name" {
  description = "Name of the Azure Windows Function App"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group"
  type        = string
}

variable "location" {
  description = "Azure region for the Windows Function App"
  type        = string
}

variable "service_plan_id" {
  description = "Resource ID of the Windows App Service Plan"
  type        = string
}

variable "storage_account_name" {
  description = "Name of the Storage Account used by the Function App"
  type        = string
}

variable "storage_account_access_key" {
  description = "Primary access key of the Storage Account (used when storage_uses_managed_identity is false)"
  type        = string
  sensitive   = true
  default     = null
}

variable "storage_uses_managed_identity" {
  description = "Whether the Function App uses Managed Identity to access the Storage Account"
  type        = bool
  default     = false
}

variable "application_insights_connection_string" {
  description = "Application Insights connection string"
  type        = string
  sensitive   = true
  default     = null
}

variable "functions_worker_runtime" {
  description = "Function App worker runtime (e.g., dotnet-isolated, dotnet, node, powershell)"
  type        = string
  default     = "dotnet-isolated"
}

variable "use_dotnet_isolated" {
  description = "Whether the .NET function uses the isolated worker model"
  type        = bool
  default     = true
}

variable "dotnet_version" {
  description = ".NET version for application_stack (e.g., v8.0)"
  type        = string
  default     = "v8.0"
}

variable "node_version" {
  description = "Node.js version for application_stack if using Node runtime (e.g., ~18, ~20)"
  type        = string
  default     = null
}

variable "powershell_core_version" {
  description = "PowerShell version for application_stack if using PowerShell runtime (e.g., 7.4)"
  type        = string
  default     = null
}

variable "always_on" {
  description = "Keep the Function App loaded even when there are no requests"
  type        = bool
  default     = true
}

variable "http2_enabled" {
  description = "Enable HTTP/2 on the Function App"
  type        = bool
  default     = true
}

variable "minimum_tls_version" {
  description = "Minimum supported TLS version"
  type        = string
  default     = "1.2"
}

variable "ftps_state" {
  description = "FTPS state (Disabled, FtpsOnly, AllAllowed)"
  type        = string
  default     = "Disabled"
}

variable "public_network_access_enabled" {
  description = "Allow public network access to the Function App"
  type        = bool
  default     = false
}

variable "virtual_network_subnet_id" {
  description = "Subnet ID for regional VNet integration (outbound traffic)"
  type        = string
  default     = null
}

variable "vnet_route_all_enabled" {
  description = "Route all outbound traffic from the Function App through the integrated VNet"
  type        = bool
  default     = true
}

variable "app_settings" {
  description = "Map of application settings (supports @Microsoft.KeyVault(...) references)"
  type        = map(string)
  default     = {}
}

variable "sticky_app_setting_names" {
  description = "List of app setting names that stay sticky to a deployment slot during swap"
  type        = list(string)
  default     = []
}

variable "identity_type" {
  description = "Managed identity type: SystemAssigned, UserAssigned, or SystemAssigned, UserAssigned"
  type        = string
  default     = "SystemAssigned"
}

variable "identity_ids" {
  description = "List of User Assigned Managed Identity resource IDs"
  type        = list(string)
  default     = []
}

variable "enable_staging_slot" {
  description = "Whether to create a deployment slot alongside the main Function App"
  type        = bool
  default     = false
}

variable "staging_slot_name" {
  description = "Name of the deployment slot"
  type        = string
  default     = "staging"
}

variable "slot_app_settings_override" {
  description = "Optional app settings specific to or overriding base app settings on the slot"
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "Tags assigned to resources"
  type        = map(string)
  default     = {}
}