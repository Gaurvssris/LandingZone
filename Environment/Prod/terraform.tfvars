subscription_id = "84dd7c9c-ad3c-4682-abd1-5403bd6ffa0d"
tenant_id       = "72ab7a0f-fc92-4a28-818b-dc0476fc945a"

location = "Central India"

# RESOURCE GROUP

resource_groups = {
  core = {
    name     = "Gaurav-Prod-Core-RG"
    location = "Central India"
  }

  network = {
    name     = "Gaurav-Prod-Network-RG"
    location = "Central India"
  }

  security = {
    name     = "Gaurav-Prod-Security-RG"
    location = "Central India"
  }
}

# MANAGEMENT GROUP

management_groups = {
  platform = {
    name         = "Dev-Platform"
    display_name = "Dev Platform"
  }
}

# ENTRA ID GROUPS

entra_groups = {
  admins = {
    display_name = "Prod-Cloud-Admins"
  }

  network = {
    display_name = "Prod-Network-Operators"
  }

  security = {
    display_name = "Prod-Security-Team"
  }
}

# VIRTUAL NETWORK

virtual_networks = {
  hub = {
    name                = "Prod-hub-vnet"
    location            = "Central India"
    resource_group_name = "Gaurav-Prod-Network-RG"
    address_space       = ["10.10.0.0/16"]
  }
}

# SUBNETS

subnets = {
  firewall = {
    name                 = "AzureFirewallSubnet"
    resource_group_name  = "Gaurav-Prod-Network-RG"
    virtual_network_name = "Prod-hub-vnet"
    address_prefixes     = ["10.10.0.0/26"]
  }

  bastion = {
    name                 = "AzureBastionSubnet"
    resource_group_name  = "Gaurav-Prod-Network-RG"
    virtual_network_name = "Prod-hub-vnet"
    address_prefixes     = ["10.10.1.0/26"]
  }

  management = {
    name                 = "snet-management"
    resource_group_name  = "Gaurav-Prod-Network-RG"
    virtual_network_name = "Prod-hub-vnet"
    address_prefixes     = ["10.10.2.0/24"]
  }
}

# NSG

nsgs = {
  management = {
    name                = "Prod-management-nsg"
    location            = "Central India"
    resource_group_name = "Gaurav-Prod-Network-RG"

    security_rules = [
      {
        name                       = "Allow-HTTPS"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        destination_port_range     = "443"
      }
    ]
  }
}

# LOG ANALYTICS

workspaces = {
  central = {
    name                = "Prod-central-law"
    location            = "Central India"
    resource_group_name = "Gaurav-Prod-Security-RG"
  }
}

# KEY VAULT

key_vaults = {
  main = {
    name                = "gssProdlzkeyvault01"
    location            = "Central India"
    resource_group_name = "Gaurav-Prod-Security-RG"
  }
}

# STORAGE ACCOUNT

storage_accounts = {
  main = {
    name                = "gssprodlzstorage02"
    location            = "Central India"
    resource_group_name = "Gaurav-Prod-Core-RG"
  }
}

# PRIVATE DNS

private_dns_zones = {
  blob = {
    name                = "privatelink.blob.core.windows.net"
    resource_group_name = "Gaurav-Prod-Network-RG"
  }
}

# OTHER MODULES - EMPTY UNTIL CONFIGURED

role_assignments       = {}
policy_definitions     = {}
policy_assignments     = {}
peerings               = {}
nsg_associations       = {}
route_tables           = {}
route_associations     = {}
public_ips             = {}
firewalls              = {}
bastions               = {}
vpn_gateways           = {}
private_endpoints      = {}
dns_links              = {}
diagnostic_settings    = {}
recovery_vaults        = {}
resource_locks         = {}
container_registries   = {}
aks_clusters           = {}
application_gateways   = {}
load_balancers         = {}
network_interfaces     = {}
virtual_machines       = {}
managed_identities     = {}
applications           = {}
service_principals     = {}