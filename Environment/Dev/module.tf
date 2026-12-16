
module "resource_groups" {
  source          = "../../Resources/azurerm_resource_group"
  resource_groups = var.resource_groups
}

module "management_groups" {
  source            = "../../Resources/azurerm_management_group"
  management_groups = var.management_groups
}

module "entra_groups" {
  source       = "../../Resources/azuread_group"
  entra_groups = var.entra_groups
}

module "role_assignments" {
  source           = "../../Resources/azurerm_role_assignment"
  role_assignments = var.role_assignments
}

module "policy_definitions" {
  source             = "../../Resources/azurerm_policy_definition"
  policy_definitions = var.policy_definitions
}

module "policy_assignments" {
  source             = "../../Resources/azurerm_policy_assignment"
  policy_assignments = var.policy_assignments
}

module "virtual_networks" {
  source           = "../../Resources/azurerm_virtual_network"
  virtual_networks = var.virtual_networks
  depends_on       = [module.resource_groups]
}

module "subnets" {
  source  = "../../Resources/azurerm_subnet"
  subnets = var.subnets

  depends_on = [module.virtual_networks]
}

module "peerings" {
  source   = "../../Resources/azurerm_virtual_network_peering"
  peerings = var.peerings
}

module "nsgs" {
  source = "../../Resources/azurerm_network_security_group"
  nsgs   = var.nsgs
  depends_on = [module.resource_groups]
}

module "nsg_associations" {
  source           = "../../Resources/azurerm_subnet_nsg_association"
  nsg_associations = var.nsg_associations
}

module "route_tables" {
  source       = "../../Resources/azurerm_route_table"
  route_tables = var.route_tables
}

module "route_associations" {
  source             = "../../Resources/azurerm_subnet_route_association"
  route_associations = var.route_associations
}

module "public_ips" {
  source     = "../../Resources/azurerm_public_ip"
  public_ips = var.public_ips
}

module "firewalls" {
  source    = "../../Resources/azurerm_firewall"
  firewalls = var.firewalls
}

module "bastions" {
  source   = "../../Resources/azurerm_bastion_host"
  bastions = var.bastions
}

module "vpn_gateways" {
  source       = "../../Resources/azurerm_vpn_gateway"
  vpn_gateways = var.vpn_gateways
}

module "private_endpoints" {
  source            = "../../Resources/azurerm_private_endpoint"
  private_endpoints = var.private_endpoints
}

module "private_dns_zones" {
  source            = "../../Resources/azurerm_private_dns_zone"
  private_dns_zones = var.private_dns_zones
  depends_on        = [module.resource_groups]
}

module "dns_links" {
  source    = "../../Resources/azurerm_private_dns_zone_vnet_link"
  dns_links = var.dns_links
}

module "workspaces" {
  source     = "../../Resources/azurerm_log_analytics_workspace"
  workspaces = var.workspaces
  depends_on = [module.resource_groups]
}

module "diagnostic_settings" {
  source              = "../../Resources/azurerm_monitor_diagnostic_setting"
  diagnostic_settings = var.diagnostic_settings
}


module "key_vaults" {
  source     = "../../Resources/azurerm_key_vault"
  tenant_id  = var.tenant_id
  key_vaults = var.key_vaults

  depends_on = [
    module.resource_groups
  ]
}


module "storage_accounts" {
  source           = "../../Resources/azurerm_storage_account"
  storage_accounts = var.storage_accounts
  depends_on       = [module.resource_groups]
}

module "recovery_vaults" {
  source          = "../../Resources/azurerm_recovery_services_vault"
  recovery_vaults = var.recovery_vaults
}

module "resource_locks" {
  source         = "../../Resources/azurerm_resource_lock"
  resource_locks = var.resource_locks
}

module "container_registries" {
  source               = "../../Resources/azurerm_container_registry"
  container_registries = var.container_registries
}

module "aks_clusters" {
  source       = "../../Resources/azurerm_kubernetes_cluster"
  aks_clusters = var.aks_clusters
}

module "application_gateways" {
  source               = "../../Resources/azurerm_application_gateway"
  application_gateways = var.application_gateways
}

module "load_balancers" {
  source         = "../../Resources/azurerm_load_balancer"
  load_balancers = var.load_balancers
}

module "network_interfaces" {
  source             = "../../Resources/azurerm_network_interface"
  network_interfaces = var.network_interfaces
}

module "virtual_machines" {
  source           = "../../Resources/azurerm_linux_virtual_machine"
  virtual_machines = var.virtual_machines
}

module "managed_identities" {
  source             = "../../Resources/azurerm_managed_identity"
  managed_identities = var.managed_identities
}

module "applications" {
  source       = "../../Resources/azuread_application"
  applications = var.applications
}

module "service_principals" {
  source             = "../../Resources/azuread_service_principal"
  service_principals = var.service_principals
}

