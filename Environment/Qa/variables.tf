variable "subscription_id" {}
variable "tenant_id" {}
variable "location" {}

variable "resource_groups" {}
variable "management_groups" {}
variable "entra_groups" {}
variable "role_assignments" {}

variable "policy_definitions" {}
variable "policy_assignments" {}

variable "virtual_networks" {}
variable "subnets" {}
variable "peerings" {}

variable "nsgs" {}
variable "nsg_associations" {}

variable "route_tables" {}
variable "route_associations" {}

variable "public_ips" {}
variable "firewalls" {}
variable "bastions" {}
variable "vpn_gateways" {}

variable "private_endpoints" {}
variable "private_dns_zones" {}
variable "dns_links" {}

variable "workspaces" {}
variable "diagnostic_settings" {}

variable "key_vaults" {}
variable "storage_accounts" {}
variable "recovery_vaults" {}
variable "resource_locks" {}

variable "container_registries" {}
variable "aks_clusters" {}

variable "application_gateways" {}
variable "load_balancers" {}

variable "network_interfaces" {}
variable "virtual_machines" {}

variable "managed_identities" {}
variable "applications" {}
variable "service_principals" {}