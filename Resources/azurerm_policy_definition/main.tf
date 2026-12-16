resource "azurerm_policy_definition" "policies" {
  for_each = var.policy_definitions

  name         = each.value.name
  policy_type  = "Custom"
  mode         = try(each.value.mode, "All")
  display_name = each.value.display_name
  description  = try(each.value.description, null)

  policy_rule = jsonencode(each.value.policy_rule)
}