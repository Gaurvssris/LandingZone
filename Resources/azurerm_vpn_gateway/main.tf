resource "azurerm_virtual_network_gateway" "vpn" {
  for_each = var.vpn_gateways

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  type     = "Vpn"
  vpn_type = "RouteBased"
  sku      = each.value.sku

  ip_configuration {
    name                 = "vpn-ipconfig"
    public_ip_address_id = each.value.public_ip_id
    subnet_id            = each.value.gateway_subnet_id
  }
}