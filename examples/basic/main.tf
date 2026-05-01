module "private_dns_zone_link" {
  source = "../.."

  name                  = "hub-link"
  private_dns_zone_name = "privatelink.blob.core.windows.net"
  resource_group_name   = "rg-management-core-we-001"
  virtual_network_id    = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-connectivity-hub-we-001/providers/Microsoft.Network/virtualNetworks/vnet-hub-we-001"
}
