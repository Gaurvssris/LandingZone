resource "azuread_application" "apps" {
  for_each = var.applications

  display_name = each.value.display_name
}