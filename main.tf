data "azurerm_key_vault_managed_hardware_security_module_key" "key_vault_managed_hardware_security_module_key_lookup" {
  for_each = var.key_vault_managed_hardware_security_module_key_lookup

  managed_hsm_id = each.value.managed_hsm_id
  name           = each.value.name

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      read = timeouts.value.read
    }
  }
}

