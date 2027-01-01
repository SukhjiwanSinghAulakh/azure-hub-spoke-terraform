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


