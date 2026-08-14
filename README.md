# Terraform Azure Private Endpoints

Terraform deployment of an Azure Private Endpoint and Private DNS integration for Azure Key Vault.

## Objective

Provide private network access to Azure Key Vault from the existing AVD virtual network without relying on the Key Vault public endpoint.

## Architecture

AVD VNet
`vnet-avd-prod`
10.0.0.0/16
        │
        ├── private_endpoints
        │   10.0.3.0/24
        │        │
        │        ▼
        │   Private Endpoint
        │   pe-kv-avd-prod
        │   10.0.3.4
        │        │
        │        ▼
        │   Azure Key Vault
        │   kv-esauprod001
        │
        └── Private DNS Zone
            privatelink.vaultcore.azure.net
            │
            └── VNet Link

## Implementation

- Consumes networking resources from Module 17 through Terraform remote state.
- Consumes the Key Vault from Module 27 through Terraform remote state.
- Deploys a Key Vault Private Endpoint.
- Uses the existing `private_endpoints` subnet.
- Creates the Key Vault Private DNS zone.
- Links the DNS zone to the existing AVD VNet.
- Uses a Private DNS Zone Group to automatically manage the Private Endpoint DNS record.

## Validation

DNS resolution was validated from inside the Azure VNet:

`kv-esauprod001.vault.azure.net`

resolved to:

`10.0.3.4`

confirming private DNS resolution through the Key Vault Private Endpoint.

## Terraform

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply