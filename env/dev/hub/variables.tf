variable "environment" {
  description = "Deployment environment"
  type        = string

  validation {
    condition     = contains(["dev", "uat", "prod"], lower(var.environment))
    error_message = "Environment must be dev, uat, or prod."
  }
}

variable "resource_groups" {
  description = "Resource Group configurations"

  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})

    timeouts = optional(object({
      create = optional(string, "90m")
      read   = optional(string, "5m")
      update = optional(string, "90m")
      delete = optional(string, "90m")
    }), {})
  }))
}


variable "virtual_networks" {
  description = "Azure Virtual Network configurations"

  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    address_space       = list(string)

    dns_servers             = optional(list(string), [])
    bgp_community           = optional(string)
    edge_zone               = optional(string)
    flow_timeout_in_minutes = optional(number)
    tags                    = optional(map(string), {})

    timeouts = optional(object({
      create = optional(string, "90m")
      read   = optional(string, "5m")
      update = optional(string, "90m")
      delete = optional(string, "90m")
    }), {})
  }))
}


variable "subnets" {
  description = "Azure Subnet configurations"

  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)

    timeouts = optional(object({
      create = optional(string, "90m")
      read   = optional(string, "5m")
      update = optional(string, "90m")
      delete = optional(string, "90m")
    }), {})
  }))
}


variable "public_ips" {
  description = "Azure Public IP configuration"

  type = map(object({

    name                = string
    resource_group_name = string
    location            = string
    allocation_method   = optional(string, "Static")
    sku                 = optional(string, "Standard")

    zones                   = optional(list(string), [])
    ip_version              = optional(string, "IPv4")
    domain_name_label       = optional(string)
    idle_timeout_in_minutes = optional(number, 4)

    tags = optional(map(string), {})

    prevent_destroy = optional(bool, false)

    timeouts = optional(object({
      create = optional(string, "90m")
      read   = optional(string, "5m")
      update = optional(string, "90m")
      delete = optional(string, "90m")
    }), {})
  }))
}

variable "bastions" {
  description = "Azure Bastion Host configurations"

  type = map(object({

    name                = string
    resource_group_name = string
    location            = string

    virtual_network_name = string
    subnet_name          = string

    public_ip_name = string

    sku         = optional(string, "Standard")
    scale_units = optional(number, 2)

    copy_paste_enabled     = optional(bool, true)
    file_copy_enabled      = optional(bool, false)
    ip_connect_enabled     = optional(bool, false)
    shareable_link_enabled = optional(bool, false)
    tunneling_enabled      = optional(bool, false)

    tags = optional(map(string), {})
  }))
}

variable "firewalls" {
  description = "Azure Firewall configuration"

  type = map(object({

    name                = string
    resource_group_name = string
    location            = string

    virtual_network_name = string
    subnet_name          = string

    public_ip_name                = string
    public_ip_resource_group_name = string

    sku_name = optional(string, "AZFW_VNet")
    sku_tier = optional(string, "Standard")

    firewall_policy_id = optional(string, null)

    threat_intel_mode = optional(string, "Alert")

    zones = optional(list(string), ["1", "2", "3"])

    tags = optional(map(string), {})
  }))
}