module "resource_group" {
  source          = "git::https://github.com/SukhjiwanSinghAulakh/resource-group.git?ref=v1.0.0"
  environment     = var.environment
  resource_groups = var.resource_groups
}

module "virtual_network" {
  source           = "git::https://github.com/SukhjiwanSinghAulakh/vnet.git?ref=v1.0.0"
  depends_on       = [module.resource_group]
  environment      = var.environment
  virtual_networks = var.virtual_networks
}

module "subnet" {
  depends_on  = [module.virtual_network]
  source      = "git::https://github.com/SukhjiwanSinghAulakh/subnet.git?ref=v1.0.0"
  environment = var.environment
  subnets     = var.subnets


}

module "public_ip" {
  source      = "git::https://github.com/SukhjiwanSinghAulakh/Public-IP.git?ref=v1.0.0"
  depends_on  = [module.resource_group]
  environment = var.environment
  public_ips  = var.public_ips
}

module "azure_bastion" {
  source   = "git::https://github.com/SukhjiwanSinghAulakh/Azure-Bastion-Terraform-Module.git?ref=v1.0.0"
  bastions = var.bastions

  depends_on = [
    module.subnet, module.public_ip
  ]

}

module "azure_firewall" {
  source    = "git::https://github.com/SukhjiwanSinghAulakh/azurerm_firewall.git?ref=v1.0.0"
  firewalls = var.firewalls
  depends_on = [
    module.subnet, module.public_ip
  ]
}


