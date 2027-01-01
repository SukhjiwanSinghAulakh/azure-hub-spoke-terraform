# ☁️ Azure Hub Infrastructure | Terraform

<p align="center">
  <img src="https://img.shields.io/badge/Microsoft_Azure-Cloud-blue?logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/Terraform-Infrastructure_as_Code-7B42BC?logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/Environment-DEV-success" />
  <img src="https://img.shields.io/badge/Region-East_US-blue" />
</p>

## 📌 Overview

This project provisions a centralized **Azure Hub Network Infrastructure** using Terraform.

The Hub network provides centralized connectivity, secure remote administration, network security, and gateway connectivity for Azure Spoke networks.

The infrastructure follows the Azure Hub-and-Spoke networking architecture.

## ✨ Features

- 🏢 Azure Resource Group provisioning
- 🌐 Hub Virtual Network deployment
- 🔹 Dedicated subnet architecture
- 🛡️ Azure Bastion Standard deployment
- 🔥 Azure Firewall Standard deployment
- 🌍 Standard Static Public IP addresses
- 🔐 Secure network access
- 🚦 Gateway subnet for VPN Gateway connectivity
- 🔁 Reusable Terraform modules
- 🏷️ Resource tagging and environment management

## 🏗️ Architecture

```text
                    Azure Subscription
                           |
                     dev-rg-hub
                           |
                    dev-vnet-hub
                    10.0.0.0/16
                           |
        +------------------+------------------+
        |                  |                  |
 AzureBastionSubnet  AzureFirewallSubnet  GatewaySubnet
   10.0.1.0/26         10.0.2.0/26         10.0.3.0/26
        |                  |                  |
   Azure Bastion      Azure Firewall      VPN Gateway
     Standard           Standard          (Gateway-ready)
        |                  |
   Bastion PIP        Firewall PIP
        |                  |
   Secure VM Access  Network Traffic Control
```

## 📋 Infrastructure Details

| Component | Configuration |
|---|---|
| Environment | DEV |
| Azure Region | East US |
| Resource Group | dev-rg-hub |
| Hub VNet | dev-vnet-hub |
| Address Space | 10.0.0.0/16 |
| Bastion SKU | Standard |
| Bastion Scale Units | 2 |
| Firewall SKU | AZFW_VNet |
| Firewall Tier | Standard |
| Public IP SKU | Standard |
| IP Allocation | Static |
| Availability Zones | 1, 2, 3 |

## 🌐 Network Address Plan

| Subnet | Address Prefix | Purpose |
|---|---|---|
| AzureBastionSubnet | 10.0.1.0/26 | Secure VM access |
| AzureFirewallSubnet | 10.0.2.0/26 | Network security |
| GatewaySubnet | 10.0.3.0/26 | VPN Gateway connectivity |

**Note:** All three subnet ranges are within the Hub VNet address space and do not overlap with each other.

## 🔐 Azure Bastion Configuration

- SKU: Standard
- Scale Units: 2
- Copy/Paste: Enabled
- File Copy: Disabled
- IP Connect: Disabled
- Shareable Link: Disabled
- Tunneling: Disabled

Azure Bastion provides secure VM connectivity through the Azure Portal without requiring public IP addresses on individual VMs.

## 🔥 Azure Firewall Configuration

- SKU Name: AZFW_VNet
- SKU Tier: Standard
- Threat Intelligence Mode: Alert
- Availability Zones: 1, 2, 3
- Dedicated AzureFirewallSubnet
- Standard Static Public IP

Azure Firewall provides centralized network traffic filtering and security for Hub-and-Spoke infrastructure.

## 🌍 Public IP Configuration

| Public IP | SKU | Allocation | IP Version |
|---|---|---|---|
| AzureFirewall | Standard | Static | IPv4 |
| AzureBastion | Standard | Static | IPv4 |

Both Public IP resources are configured with availability zones 1, 2 and 3.

## ⚙️ Terraform Configuration

### Environment

```hcl
environment = "dev"
```

### Resource Group

```hcl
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
```

### Virtual Network

```hcl
virtual_networks = {
  vnet-hub = {
    name                = "hub"
    resource_group_name = "dev-rg-hub"
    location            = "East US"
    address_space       = ["10.0.0.0/16"]
  }
}
```

### Subnets

The Hub network contains three dedicated subnets:

- AzureBastionSubnet
- AzureFirewallSubnet
- GatewaySubnet

### Public IPs

Two Standard Static Public IP resources are configured for Azure Bastion and Azure Firewall.

### Bastion and Firewall

Both services are deployed inside the Hub VNet using their respective dedicated subnets.

## 🚀 Terraform Deployment

Run the following commands from the development environment directory.

### 1. Initialize Terraform

```bash
terraform init
```

### 2. Format Configuration

```bash
terraform fmt -recursive
```

### 3. Validate Configuration

```bash
terraform validate
```

### 4. Review Deployment Plan

```bash
terraform plan
```

### 5. Deploy Infrastructure

```bash
terraform apply
```

### 6. View Outputs

```bash
terraform output
```

### 7. Destroy Infrastructure

```bash
terraform destroy
```

⚠️ Review dependencies before destroying Hub infrastructure because Spoke networks and connected resources may depend on it.

## 🔒 Security Best Practices

- Use Azure Bastion for secure administrative access.
- Route appropriate network traffic through Azure Firewall.
- Apply least-privilege Azure RBAC permissions.
- Enable Firewall diagnostic settings and monitoring.
- Use Network Security Groups where required.
- Keep Public IP exposure to a minimum.
- Use Azure Firewall Policy for centralized rule management.
- Configure User Defined Routes for Spoke traffic where required.

## 📚 Azure Documentation

- [Azure Hub-and-Spoke Network Topology](https://learn.microsoft.com/azure/architecture/networking/architecture/hub-spoke)
- [Azure Virtual Network](https://learn.microsoft.com/azure/virtual-network/virtual-networks-overview)
- [Azure Bastion](https://learn.microsoft.com/azure/bastion/bastion-overview)
- [Azure Firewall](https://learn.microsoft.com/azure/firewall/overview)
- [Azure VPN Gateway](https://learn.microsoft.com/azure/vpn-gateway/vpn-gateway-about-vpngateways)
- [Terraform AzureRM Provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)

---

<p align="center">
  ☁️ Built with Microsoft Azure
  <br/>
  ⚙️ Infrastructure as Code with Terraform
  <br/>
  🔐 Secure Hub Network Architecture
</p>