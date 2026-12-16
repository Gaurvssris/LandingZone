resource "azuread_group" "groups" {
  for_each = var.entra_groups

  display_name     = each.value.display_name
  description      = try(each.value.description, null)
  security_enabled = true
  mail_enabled     = false
}