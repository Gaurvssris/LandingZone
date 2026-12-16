resource "azuread_service_principal" "sp" {
  for_each = var.service_principals

  client_id = each.value.client_id
}