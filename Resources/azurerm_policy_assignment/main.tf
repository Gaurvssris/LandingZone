resource "azurerm_management_group_policy_assignment" "assignments" {
  for_each = var.policy_assignments

  name                 = each.value.name
  management_group_id  = each.value.management_group_id
  policy_definition_id = each.value.policy_definition_id
  display_name         = each.value.display_name
}