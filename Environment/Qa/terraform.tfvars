
subscription_id = "84dd7c9c-ad3c-4682-abd1-5403bd6ffa0d"
tenant_id       = "72ab7a0f-fc92-4a28-818b-dc0476fc945a"

location = "Central India"

# RESOURCE GROUPS

resource_groups = {
  core = {
    name     = "Gaurav-Qa-Core-RG"
    location = "Central India"
  }

  network = {
    name     = "Gaurav-Qa-Network-RG"
    location = "Central India"
  }

  security = {
    name     = "Gaurav-Qa-Security-RG"
    location = "Central India"
  }
}

# MANAGEMENT GROUP

management_groups = {
  platform = {
    name         = "Qa-Platform1"
    display_name = "Qa Platform1"
  }
}

# ENTRA ID GROUPS

entra_groups = {
  admins = {
    display_name = "Qa-Cloud-Admins"
  }

  network = {
    display_name = "Qa-Network-Operators"
  }

  security = {
    display_name = "Qa-Security-Team"
  }
}

# VIRTUAL NETWORK

virtual_networks = {
  hub = {
    name                = "Qa-hub-vnet"
    location            = "Central India"
    resource_group_name = "Gaurav-Qa-Core-RG"
    address_space       = ["10.10.0.0/16"]
  }
}

# SUBNETS

subnets = {
  firewall = {
    name                 = "AzureFirewallSubnet"
    resource_group_name  = "Gaurav-Qa-Core-RG"
    virtual_network_name = "Qa-hub-vnet"
    address_prefixes     = ["10.10.0.0/26"]
  }

  bastion = {
    name                 = "AzureBastionSubnet"
    resource_group_name  = "Gaurav-Qa-Core-RG"
    virtual_network_name = "Qa-hub-vnet"
    address_prefixes     = ["10.10.1.0/26"]
  }

  management = {
    name                 = "snet-management"
    resource_group_name  = "Gaurav-Qa-Core-RG"
    virtual_network_name = "Qa-hub-vnet"
    address_prefixes     = ["10.10.2.0/24"]
  }
}

# NSG

nsgs = {
  management = {
    name                = "qa-management-nsg"
    location            = "Central India"
    resource_group_name = "Gaurav-Qa-Core-RG"

    security_rules = [
      {
        name                   = "Allow-HTTPS"
        priority               = 100
        direction              = "Inbound"
        access                 = "Allow"
        protocol               = "Tcp"
        destination_port_range = "443"
      }
    ]
  }
}

# LOG ANALYTICS

workspaces = {
  central = {
    name                = "Qa-central-law"
    location            = "Central India"
    resource_group_name = "Gaurav-Qa-Core-RG"
  }
}

# KEY VAULT

key_vaults = {
  main = {
    name                = "gssqalzkeyvault02"
    location            = "Central India"
    resource_group_name = "Gaurav-Qa-Core-RG"
  }
}

# STORAGE ACCOUNT

storage_accounts = {
  main = {
    name                = "gssqalzstorage01"
    location            = "Central India"
    resource_group_name = "Gaurav-Qa-Core-RG"
  }
}

# PRIVATE DNS

private_dns_zones = {
  blob = {
    name                = "privatelink.blob.core.windows.net"
    resource_group_name = "Gaurav-Qa-Core-RG"
  }
}

# OTHER MODULES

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
