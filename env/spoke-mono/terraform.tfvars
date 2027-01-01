environment = "dev"
resource_groups = {
  rg-spoke = {
    name     = "spoke-mono"
    location = "East US"

    tags = {
      Project     = "Azure-Terraform"
      Environment = "Dev-spoke-mono"
    }
  }
}

virtual_networks = {
  vnet-spoke = {
    name                = "spoke-mono"
    resource_group_name = "dev-rg-spoke-mono"
    location            = "East US"
    address_space       = ["10.1.0.0/16"]

    tags = {
      Project     = "Azure-Terraform"
      Environment = "Dev-Spoke-Mono"
    }
  }

}

subnets = {
  private-endpoints = {
    name             = "private-endpoints"
    resource_group_name  = "dev-rg-hub"
    virtual_network_name = "dev-rg-spoke-mono"
    address_prefixes = ["10.1.1.0/24"]
  }
   frontend = {
    name             = "frontend"
    resource_group_name  = "dev-rg-hub"
    virtual_network_name = "dev-rg-spoke-mono"
    address_prefixes = ["10.1.2.0/24"]
  }
  backend = {
      name             = "backend"
      resource_group_name  = "dev-rg-hub"
      virtual_network_name = "dev-rg-spoke-mono"
      address_prefixes = ["10.1.3.0/24"]
  }
  appgw = {
    name             = "appgw"
    resource_group_name  = "dev-rg-hub"
    virtual_network_name = "dev-rg-spoke-mono"
    address_prefixes = ["10.1.4.0/24"]
 }
}