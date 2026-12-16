resource "azurerm_management_lock" "locks" {
  for_each = var.resource_locks

  name       = each.value.name
  scope      = each.value.scope
  lock_level = each.value.lock_level
  notes      = "Managed by Terraform"
}