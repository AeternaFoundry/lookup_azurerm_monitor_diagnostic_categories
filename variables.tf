variable "monitor_diagnostic_categories_lookup" {
  description = <<EOT
Map of monitor_diagnostic_categories_lookup, attributes below
Required:
    - resource_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    resource_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.monitor_diagnostic_categories_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.resource_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

