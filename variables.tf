variable "key_vault_managed_hardware_security_module_key_lookup" {
  description = <<EOT
Map of key_vault_managed_hardware_security_module_key_lookup, attributes below
Required:
    - managed_hsm_id
    - name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    managed_hsm_id = string
    name           = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

