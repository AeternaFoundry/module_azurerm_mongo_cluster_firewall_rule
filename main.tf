resource "azurerm_mongo_cluster_firewall_rule" "mongo_cluster_firewall_rules" {
  for_each = var.mongo_cluster_firewall_rules

  end_ip_address   = each.value.end_ip_address
  mongo_cluster_id = each.value.mongo_cluster_id
  name             = each.value.name
  start_ip_address = each.value.start_ip_address

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

