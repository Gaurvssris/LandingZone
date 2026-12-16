resource "azurerm_management_group" "groups" {
  for_each = var.management_groups

  name                       = each.value.name
  display_name               = each.value.display_name
  parent_management_group_id = try(each.value.parent_id, null)
}