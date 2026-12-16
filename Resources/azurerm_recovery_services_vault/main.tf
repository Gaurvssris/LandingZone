resource "azurerm_recovery_services_vault" "vault" {
  for_each = var.recovery_vaults

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  sku = "Standard"

}