data "azurerm_resource_group" "avd" {
  name = data.terraform_remote_state.networking.outputs.resource_group_name
}

resource "azurerm_private_endpoint" "key_vault" {
  name                = "pe-kv-avd-prod"
  location            = data.azurerm_resource_group.avd.location
  resource_group_name = data.azurerm_resource_group.avd.name
  subnet_id           = data.terraform_remote_state.networking.outputs.subnet_ids["private_endpoints"]

  private_service_connection {
    name                           = "psc-kv-avd-prod"
    is_manual_connection           = false
    private_connection_resource_id = data.terraform_remote_state.keyvault.outputs.key_vault_id
    subresource_names              = ["vault"]
  }
  #Creation of A record that will point to the keyvault
  private_dns_zone_group {
    name                 = "key-vault-dns-zone-group"
    private_dns_zone_ids = [azurerm_private_dns_zone.key_vault.id]
  }
  tags = var.tags
}
resource "azurerm_private_dns_zone" "key_vault" {
  name                = "privatelink.vaultcore.azure.net"
  resource_group_name = data.azurerm_resource_group.avd.name

  tags = var.tags
}

resource "azurerm_private_dns_zone_virtual_network_link" "key_vault" {
  name                  = "link-kv-avd-prod"
  resource_group_name   = data.azurerm_resource_group.avd.name
  private_dns_zone_name = azurerm_private_dns_zone.key_vault.name
  virtual_network_id    = data.terraform_remote_state.networking.outputs.vnet_id
  registration_enabled  = false
  tags                  = var.tags
}