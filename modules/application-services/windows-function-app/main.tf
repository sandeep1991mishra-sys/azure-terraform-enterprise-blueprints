locals {
  has_system_identity = contains(["SystemAssigned", "SystemAssigned, UserAssigned"], var.identity_type)
  has_user_identity   = contains(["UserAssigned", "SystemAssigned, UserAssigned"], var.identity_type)
  is_dotnet_runtime   = contains(["dotnet", "dotnet-isolated"], var.functions_worker_runtime)

  base_app_settings = merge(
    {
      FUNCTIONS_WORKER_RUNTIME = var.functions_worker_runtime
      WEBSITE_RUN_FROM_PACKAGE = "1"
    },
    var.application_insights_connection_string != null ? {
      APPLICATIONINSIGHTS_CONNECTION_STRING = var.application_insights_connection_string
    } : {},
    var.app_settings
  )

  slot_app_settings = merge(
    local.base_app_settings,
    var.slot_app_settings_override
  )
}

resource "azurerm_windows_function_app" "this" {
  name                = var.function_app_name
  resource_group_name = var.resource_group_name
  location            = var.location
  service_plan_id     = var.service_plan_id

  storage_account_name          = var.storage_account_name
  storage_account_access_key    = var.storage_uses_managed_identity ? null : var.storage_account_access_key
  storage_uses_managed_identity = var.storage_uses_managed_identity

  https_only                    = true
  public_network_access_enabled = var.public_network_access_enabled
  virtual_network_subnet_id     = var.virtual_network_subnet_id

  app_settings = local.base_app_settings

  dynamic "sticky_settings" {
    for_each = length(var.sticky_app_setting_names) > 0 ? [1] : []
    content {
      app_setting_names = var.sticky_app_setting_names
    }
  }

  site_config {
    always_on                              = var.always_on
    http2_enabled                          = var.http2_enabled
    ftps_state                             = var.ftps_state
    minimum_tls_version                    = var.minimum_tls_version
    vnet_route_all_enabled                 = var.virtual_network_subnet_id != null ? var.vnet_route_all_enabled : false
    application_insights_connection_string = var.application_insights_connection_string
    use_32_bit_worker                      = false

    application_stack {
      dotnet_version          = local.is_dotnet_runtime ? var.dotnet_version : null
      node_version            = var.functions_worker_runtime == "node" ? var.node_version : null
      powershell_core_version = var.functions_worker_runtime == "powershell" ? var.powershell_core_version : null
    }
  }

  identity {
    type         = var.identity_type
    identity_ids = local.has_user_identity ? var.identity_ids : null
  }

  tags = var.tags

  lifecycle {
    ignore_changes = [
      app_settings["WEBSITE_RUN_FROM_PACKAGE"],
      app_settings["WEBSITE_CONTENTSHARE"]
    ]
  }
}

resource "azurerm_windows_function_app_slot" "this" {
  count           = var.enable_staging_slot ? 1 : 0
  name            = var.staging_slot_name
  function_app_id = azurerm_windows_function_app.this.id

  storage_account_name          = var.storage_account_name
  storage_account_access_key    = var.storage_uses_managed_identity ? null : var.storage_account_access_key
  storage_uses_managed_identity = var.storage_uses_managed_identity

  https_only                    = true
  public_network_access_enabled = var.public_network_access_enabled
  virtual_network_subnet_id     = var.virtual_network_subnet_id

  app_settings = local.slot_app_settings

  site_config {
    always_on                              = var.always_on
    http2_enabled                          = var.http2_enabled
    ftps_state                             = var.ftps_state
    minimum_tls_version                    = var.minimum_tls_version
    vnet_route_all_enabled                 = var.virtual_network_subnet_id != null ? var.vnet_route_all_enabled : false
    application_insights_connection_string = var.application_insights_connection_string
    use_32_bit_worker                      = false

    application_stack {
      dotnet_version          = local.is_dotnet_runtime ? var.dotnet_version : null
      node_version            = var.functions_worker_runtime == "node" ? var.node_version : null
      powershell_core_version = var.functions_worker_runtime == "powershell" ? var.powershell_core_version : null
    }
  }

  identity {
    type         = var.identity_type
    identity_ids = local.has_user_identity ? var.identity_ids : null
  }

  tags = var.tags

  lifecycle {
    ignore_changes = [
      app_settings["WEBSITE_RUN_FROM_PACKAGE"],
      app_settings["WEBSITE_CONTENTSHARE"]
    ]
  }
}