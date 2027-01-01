# ☁️ Azure Hub Infrastructure | Terraform

<p align="center">
  <img src="https://img.shields.io/badge/Microsoft-Azure-0078D4?logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/IaC-Terraform-7B42BC?logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/Environment-DEV-blue" />
  <img src="https://img.shields.io/badge/Region-East%20US-orange" />
  <img src="https://img.shields.io/badge/Network-Hub%20Architecture-green" />
</p>

## 📌 Project Overview

This project provisions a secure **Azure Hub Network Infrastructure** using Terraform.

The Hub network provides centralized network connectivity and security services for future Spoke networks.

### 🎯 Key Components

- 🌐 Azure Resource Group
- 🕸️ Azure Virtual Network (VNet)
- 🧩 Azure Subnets
- 🌍 Azure Public IP Addresses
- 🛡️ Azure Bastion
- 🔥 Azure Firewall
- 🚪 Gateway Subnet (VPN Gateway ready)

---

## 🏗️ Architecture

```text
                  ☁️ Microsoft Azure
                          |
                  📁 dev-rg-hub
                          |
                  🌐 dev-vnet-hub
                    10.0.0.0/16
                          |
          ┌───────────────┼────────────────┐
          |               |                |
          ▼               ▼                ▼
  🛡️ AzureBastionSubnet  🔥 AzureFirewallSubnet  🚪 GatewaySubnet
      10.0.1.0/26          10.0.2.0/26          10.0.3.0/26
          |               |                |
          ▼               ▼                ▼
   Azure Bastion      Azure Firewall      VPN Gateway
     Standard           Standard          (Future)
          |               |
          ▼               ▼
     Private VM       Network Security
       Access           & Traffic Control
```

*Note: VPN Gateway is shown as future-ready; it is not provisioned by the configuration below.*

---

## 📋 Infrastructure Configuration

| Resource | Name | Configuration |
|---|---|---|
| Resource Group | `dev-rg-hub` | East US |
| Virtual Network | `dev-vnet-hub` | `10.0.0.0/16` |
| Bastion Subnet | `AzureBastionSubnet` | `10.0.1.0/26` |
| Firewall Subnet | `AzureFirewallSubnet` | `10.0.2.0/26` |
| Gateway Subnet | `GatewaySubnet` | `10.0.3.0/26` |
| Bastion | `dev-bastion` | Standard |
| Firewall | `dev-azure-firewall` | Standard |

## 🌐 Network Address Plan

| Subnet | Address Prefix | Purpose |
|---|---|---|
| AzureBastionSubnet | `10.0.1.0/26` | Secure VM access |
| AzureFirewallSubnet | `10.0.2.0/26` | Centralized traffic filtering |
| GatewaySubnet | `10.0.3.0/26` | VPN Gateway integration |

## 🌍 Public IP Configuration

| Public IP | SKU | Allocation | IP Version | Zones |
|---|---|---|---|---|
| AzureFirewall | Standard | Static | IPv4 | 1, 2, 3 |
| AzureBastion | Standard | Static | IPv4 | 1, 2, 3 |

## 🛡️ Azure Bastion Configuration

| Setting | Value |
|---|---|
| Name | `dev-bastion` |
| Resource Group | `dev-rg-hub` |
| Virtual Network | `dev-vnet-hub` |
| Subnet | `AzureBastionSubnet` |
| SKU | Standard |
| Scale Units | 2 |
| Copy/Paste | Enabled |
| File Copy | Disabled |
| IP Connect | Disabled |
| Shareable Link | Disabled |
| Tunneling | Disabled |

## 🔥 Azure Firewall Configuration

| Setting | Value |
|---|---|
| Name | `dev-azure-firewall` |
| Resource Group | `dev-rg-hub` |
| Virtual Network | `dev-vnet-hub` |
| Subnet | `AzureFirewallSubnet` |
| SKU Name | `AZFW_VNet` |
| SKU Tier | Standard |
| Threat Intelligence | Alert |
| Availability Zones | 1, 2, 3 |

---

## ⚙️ Terraform Configuration

### 1. Environment Variables

```hcl
environment = "dev"
```

### 2. Resource Group

```hcl
resource_groups = {
  hub = {
    name     = "dev-rg-hub"
    location = "East US"
  }
}
```

### 3. Virtual Network

```hcl
virtual_networks = {
  hub = {
    name                = "dev-vnet-hub"
    resource_group_name = "dev-rg-hub"
    location            = "East US"
    address_space       = ["10.0.0.0/16"]
  }
}
```

### 4. Subnets

```hcl
subnets = {
  bastion = {
    name                 = "AzureBastionSubnet"
    resource_group_name  = "dev-rg-hub"
    virtual_network_name = "dev-vnet-hub"
    address_prefixes     = ["10.0.1.0/26"]
  }

  firewall = {
    name                 = "AzureFirewallSubnet"
    resource_group_name  = "dev-rg-hub"
    virtual_network_name = "dev-vnet-hub"
    address_prefixes     = ["10.0.2.0/26"]
  }

  gateway = {
    name                 = "GatewaySubnet"
    resource_group_name  = "dev-rg-hub"
    virtual_network_name = "dev-vnet-hub"
    address_prefixes     = ["10.0.3.0/26"]
  }
}
```

### 5. Public IP Addresses

```hcl
public_ips = {
  AzureFirewall = {
    name                = "AzureFirewall"
    resource_group_name = "dev-rg-hub"
    location            = "East US"
    allocation_method   = "Static"
    sku                 = "Standard"
    ip_version          = "IPv4"
    zones               = ["1", "2", "3"]
    domain_name_label   = "dev-azurefirewall-public"
  }

  AzureBastion = {
    name                = "AzureBastion"
    resource_group_name = "dev-rg-hub"
    location            = "East US"
    allocation_method   = "Static"
    sku                 = "Standard"
    ip_version          = "IPv4"
    zones               = ["1", "2", "3"]
    domain_name_label   = "dev-azurebastion-public"
  }
}
```

### 6. Azure Bastion

```hcl
bastions = {
  hub = {
    name                = "dev-bastion"
    resource_group_name = "dev-rg-hub"
    location            = "East US"

    virtual_network_name = "dev-vnet-hub"
    subnet_name          = "AzureBastionSubnet"

    public_ip_name = "AzureBastion"

    sku         = "Standard"
    scale_units = 2

    copy_paste_enabled       = true
    file_copy_enabled        = false
    ip_connect_enabled       = false
    shareable_link_enabled   = false
    tunneling_enabled        = false
  }
}
```

### 7. Azure Firewall

```hcl
azure_firewalls = {
  hub = {
    name                = "dev-azure-firewall"
    resource_group_name = "dev-rg-hub"
    location            = "East US"

    virtual_network_name = "dev-vnet-hub"
    subnet_name          = "AzureFirewallSubnet"

    public_ip_name                = "AzureFirewall"
    public_ip_resource_group_name = "dev-rg-hub"

    sku_name         = "AZFW_VNet"
    sku_tier         = "Standard"
    threat_intel_mode = "Alert"

    zones = ["1", "2", "3"]
  }
}
```

---

## 📂 Suggested Project Structure

```text
terraform-hub-spoke/
│
├── module/
│   ├── Resource-Group/
│   ├── Virtual-Network/
│   ├── Subnet/
│   ├── Public-IP/
│   ├── Bastion/
│   └── Azure-Firewall/
│
└── env/
    └── dev/
        ├── main.tf
        ├── provider.tf
        ├── backend.tf
        ├── variables.tf
        ├── terraform.tfvars
        └── outputs.tf
```

*Adjust the folder names to match the actual repository structure.*

---

## 🚀 Deployment Guide

### Prerequisites

- Azure Subscription
- Azure CLI
- Terraform
- Azure Contributor permissions (and any additional permissions required for networking resources)

### Step 1: Login to Azure

```powershell
az login
```

### Step 2: Select Subscription

```powershell
az account set --subscription "<SUBSCRIPTION_ID>"
```

### Step 3: Initialize Terraform

```powershell
terraform init
```

### Step 4: Format Terraform Files

```powershell
terraform fmt -recursive
```

### Step 5: Validate Configuration

```powershell
terraform validate
```

### Step 6: Review Deployment Plan

```powershell
terraform plan
```

### Step 7: Deploy Infrastructure

```powershell
terraform apply
```

### Step 8: Destroy Infrastructure

```powershell
terraform destroy
```

⚠️ **Warning:** Destroying the Hub infrastructure can disconnect connected Spoke networks and workloads. Review the Terraform plan before applying destructive changes.

---

## 🔐 Security Best Practices

- 🛡️ Use Azure Bastion instead of exposing VM RDP/SSH ports publicly.
- 🔥 Route appropriate outbound traffic through Azure Firewall.
- 🔑 Use Azure RBAC and least-privilege permissions.
- 🌐 Keep management and workload subnets separated.
- 🔒 Store Terraform state securely in an Azure Storage backend.
- 🔍 Enable diagnostic settings and monitor firewall logs.
- 🚫 Avoid hardcoding secrets in Terraform files.

## 📚 Official Documentation

- [Azure Virtual Network](https://learn.microsoft.com/azure/virtual-network/)
- [Azure Bastion](https://learn.microsoft.com/azure/bastion/)
- [Azure Firewall](https://learn.microsoft.com/azure/firewall/)
- [Terraform AzureRM Provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)

---

<p align="center">
  <b>🚀 Built with ❤️ using Terraform & Microsoft Azure</b>
</p>
