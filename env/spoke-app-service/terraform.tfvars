environment = "dev"
resource_groups = {
  rg-spoke = {
    name     = "spoke-app-service"
    location = "East US"

    tags = {
      Project     = "Azure-Terraform"
      Environment = "Dev-Spoke-App-Service"
    }
  }
}

virtual_networks = {
  vnet-spoke = {
    name                = "spoke-app-service"
    resource_group_name = "dev-rg-spoke-app-service"
    location            = "East US"
    address_space       = ["10.3.0.0/16"]

    tags = {
      Project     = "Azure-Terraform"
      Environment = "Dev-Spoke-App-Service"
    }
  }

}

subnets = {
   private-endpoints = {
    name             = "private-endpoints"
    resource_group_name  = "dev-rg-spoke-app-service"
    virtual_network_name = "dev-rg-spoke-app-service"
    address_prefixes = ["10.3.1.0/24"]
  }

  app_service = {
    name                 = "app_service"
    resource_group_name  = "dev-rg-spoke-app-service"
    virtual_network_name = "dev-rg-spoke-app-service"
    address_prefixes     = ["10.3.2.0/26"]
  }
  appgw = {
    name             = "appgw"
    resource_group_name  = "dev-rg-hub"
    virtual_network_name = "dev-rg-spoke-mono"
    address_prefixes = ["10.3.3.0/24"]
 }
  
}

