output "private_endpoint_id" {
  description = "Resource ID of the Key Vault private endpoint."
  value       = azurerm_private_endpoint.key_vault.id
}

output "private_endpoint_ip" {
  description = "Private IP address assigned to the Key Vault private endpoint."
  value       = azurerm_private_endpoint.key_vault.private_service_connection[0].private_ip_address
}

output "private_dns_zone_id" {
  description = "Resource ID of the Key Vault private DNS zone."
  value       = azurerm_private_dns_zone.key_vault.id
}