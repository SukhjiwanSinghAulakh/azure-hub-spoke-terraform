environment = "dev"
resource_groups = {
  rg-hub = {
    name     = "hub"
    location = "East US"

    tags = {
      Project     = "Azure-Terraform"
      Environment = "Dev-hub"
    }
  }
}

virtual_networks = {
  vnet-hub = {
    name                = "hub"
    resource_group_name = "dev-rg-hub"
    location            = "East US"
    address_space       = ["10.0.0.0/16"]

    tags = {
      Project     = "Azure-Terraform"
      Environment = "Dev-Hub"
    }
  }

}

subnets = {
  AzureBastionSubnet = {
    name                 = "AzureBastionSubnet"
    resource_group_name  = "dev-rg-hub"
    virtual_network_name = "dev-vnet-hub"
    address_prefixes     = ["10.0.1.0/26"]
  }

  AzureFirewallSubnet = {
    name                 = "AzureFirewallSubnet"
    resource_group_name  = "dev-rg-hub"
    virtual_network_name = "dev-vnet-hub"
    address_prefixes     = ["10.0.2.0/26"]
  }
  GatewaySubnet = {
    name                 = "GatewaySubnet"
    resource_group_name  = "dev-rg-hub"
    virtual_network_name = "dev-vnet-hub"
    address_prefixes     = ["10.0.3.0/26"]
  }

}


public_ips = {
  AzureFirewall = {
    name                = "AzureFirewall"
    resource_group_name = "dev-rg-hub"
    location            = "East US"

    allocation_method = "Static"
    sku               = "Standard"

    ip_version = "IPv4"

    zones = ["1", "2", "3"]

    domain_name_label = "dev-azurefirewall-public"

    tags = {
      Environment = "DEV"
      Project     = "Azure-Terraform"
      Owner       = "CTO-Dev-Team"
    }
  }
  AzureBastion = {
    name                = "AzureBastion"
    resource_group_name = "dev-rg-hub"
    location            = "East US"

    allocation_method = "Static"
    sku               = "Standard"

    ip_version = "IPv4"

    zones = ["1", "2", "3"]

    domain_name_label = "dev-azurebastion-public"

    tags = {
      Environment = "DEV"
      Project     = "Azure-Terraform"
      Owner       = "CTO-Dev-Team"
    }
  }

}

bastions = {
  app = {
    name                = "dev-bastion"
    resource_group_name = "dev-rg-hub"
    location            = "East US"

    virtual_network_name = "dev-vnet-hub"
    subnet_name          = "AzureBastionSubnet"

    # Existing Public IP
    public_ip_name = "dev-pip-AzureBastion"

    sku         = "Standard"
    scale_units = 2

    copy_paste_enabled     = true
    file_copy_enabled      = false
    ip_connect_enabled     = false
    shareable_link_enabled = false
    tunneling_enabled      = false

    tags = {
      Project     = "nxtops-hub-Terraform"
      environment = "dev"
      ManagedBy   = "Terraform"
    }
  }
}

firewalls = {

  hub = {

    name                = "dev-azure-firewall"
    resource_group_name = "dev-rg-hub"
    location            = "East US"

    virtual_network_name = "dev-vnet-hub"

    # Already created in Subnet module
    subnet_name = "AzureFirewallSubnet"

    # Existing Standard Static Public IP
    public_ip_name                = "dev-pip-AzureFirewall"
    public_ip_resource_group_name = "dev-rg-hub"

    sku_name = "AZFW_VNet"
    sku_tier = "Standard"

    threat_intel_mode = "Alert"

    zones = ["1", "2", "3"]

    tags = {
      Project     = "nxtops-on-hub-Terraform"
      environment = "dev-hub"
    }
  }
}