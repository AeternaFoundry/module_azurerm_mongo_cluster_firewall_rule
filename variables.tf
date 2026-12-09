variable "mongo_cluster_firewall_rules" {
  description = <<EOT
Map of mongo_cluster_firewall_rules, attributes below
Required:
    - end_ip_address
    - mongo_cluster_id
    - name
    - start_ip_address
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    end_ip_address   = string
    mongo_cluster_id = string
    name             = string
    start_ip_address = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.mongo_cluster_firewall_rules : (
        can(regex("^[a-zA-Z0-9][a-zA-Z0-9.\\-_]{0,79}$", v.name))
      )
    ])
    error_message = "`name` must be between 1 and 80 characters. It must start with an alphanumeric character and can contain alphanumeric characters, dots (.), hyphens (-), and underscores (_)."
  }
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

