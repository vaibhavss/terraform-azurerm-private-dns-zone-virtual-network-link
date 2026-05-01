output "id" {
  description = "The private DNS zone virtual network link ID."
  value       = azurerm_private_dns_zone_virtual_network_link.this.id
}

output "name" {
  description = "The private DNS zone virtual network link name."
  value       = azurerm_private_dns_zone_virtual_network_link.this.name
}

output "private_dns_zone_name" {
  description = "The linked private DNS zone name."
  value       = azurerm_private_dns_zone_virtual_network_link.this.private_dns_zone_name
}

output "virtual_network_id" {
  description = "The linked virtual network ID."
  value       = azurerm_private_dns_zone_virtual_network_link.this.virtual_network_id
}
