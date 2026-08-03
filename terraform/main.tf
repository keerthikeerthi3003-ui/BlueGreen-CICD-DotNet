resource "azurerm_resource_group" "dev_rg" {
  name     = var.dev_resource_group_name
  location = var.location
}

resource "azurerm_resource_group" "staging_rg" {
  name     = var.staging_resource_group_name
  location = var.location
}

resource "azurerm_resource_group" "prod_rg" {
  name     = var.prod_resource_group_name
  location = var.location
}
resource "azurerm_service_plan" "dev_plan" {
  name                = var.dev_app_service_plan_name
  resource_group_name = azurerm_resource_group.dev_rg.name
  location            = azurerm_resource_group.dev_rg.location

  os_type  = "Linux"
  sku_name = "B1"
}

resource "azurerm_service_plan" "staging_plan" {
  name                = var.staging_app_service_plan_name
  resource_group_name = azurerm_resource_group.staging_rg.name
  location            = azurerm_resource_group.staging_rg.location

  os_type  = "Linux"
  sku_name = "B1"
}

resource "azurerm_service_plan" "prod_plan" {
  name                = var.prod_app_service_plan_name
  resource_group_name = azurerm_resource_group.prod_rg.name
  location            = azurerm_resource_group.prod_rg.location

  os_type  = "Linux"
  sku_name = "S1"
}
resource "azurerm_linux_web_app" "dev_app" {
  name                = var.dev_app_name
  resource_group_name = azurerm_resource_group.dev_rg.name
  location            = azurerm_resource_group.dev_rg.location
  service_plan_id     = azurerm_service_plan.dev_plan.id

  site_config {
    always_on = true

    application_stack {
      dotnet_version = "10.0"
    }
  }

  app_settings = {
    ASPNETCORE_ENVIRONMENT = "Development"
  }
}

resource "azurerm_linux_web_app" "staging_app" {
  name                = var.staging_app_name
  resource_group_name = azurerm_resource_group.staging_rg.name
  location            = azurerm_resource_group.staging_rg.location
  service_plan_id     = azurerm_service_plan.staging_plan.id

  site_config {
    always_on = true

    application_stack {
      dotnet_version = "10.0"
    }
  }

  app_settings = {
    ASPNETCORE_ENVIRONMENT = "Staging"
  }
}

resource "azurerm_linux_web_app" "prod_app" {
  name                = var.prod_app_name
  resource_group_name = azurerm_resource_group.prod_rg.name
  location            = azurerm_resource_group.prod_rg.location
  service_plan_id     = azurerm_service_plan.prod_plan.id

  site_config {
    always_on = true

    application_stack {
      dotnet_version = "10.0"
    }
  }

  app_settings = {
    ASPNETCORE_ENVIRONMENT = "Production"
  }
}
resource "azurerm_linux_web_app_slot" "green_slot" {
  name           = var.green_slot_name
  app_service_id = azurerm_linux_web_app.prod_app.id

  site_config {
    always_on = true

    application_stack {
      dotnet_version = "10.0"
    }
  }

  app_settings = {
    ASPNETCORE_ENVIRONMENT = "Production"
    DEPLOYMENT_SLOT        = "Green"
  }
}