environment = "dev"
resource_groups = {
  rg-spoke = {
    name     = "spoke-micro"
    location = "East US"

    tags = {
      Project     = "Azure-Terraform"
      Environment = "Dev-Spoke-Micro"
    }
  }
}

virtual_networks = {
  vnet-spoke = {
    name                = "spoke-micro"
    resource_group_name = "dev-rg-spoke-micro"
    location            = "East US"
    address_space       = ["10.2.0.0/16"]

    tags = {
      Project     = "Azure-Terraform"
      Environment = "Dev-Hub"
    }
  }

}

subnets = {
 aks-nodes = {
    name                 = "aks-nodes"
    resource_group_name  = "dev-rg-spoke-micro"
    virtual_network_name = "dev-vnet-spoke-micro"
    address_prefixes     = ["10.2.1.0/26"]
  }
  private-endpoints = {
    name             = "private-endpoints"
    resource_group_name  = "dev-rg-spoke-app-service"
    virtual_network_name = "dev-rg-spoke-app-service"
    address_prefixes = ["10.3.1.0/24"]
  }
  AzureFirewallSubnet = {
    name                 = "AzureFirewallSubnet"
    resource_group_name  = "dev-rg-hub"
    virtual_network_name = "dev-vnet-hub"
    address_prefixes     = ["10.3.2.0/26"]
  }
  appgw = {
    name             = "appgw"
    resource_group_name  = "dev-rg-hub"
    virtual_network_name = "dev-rg-spoke-mono"
    address_prefixes = ["10.3.4.0/24"]
 }
}


