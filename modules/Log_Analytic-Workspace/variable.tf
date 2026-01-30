variable "logworkspaces" {
  type = map(object({
    workspace_name    = string
    location          = string
    rg_name           = string
    sku               = string
    retention_in_days = number
    tags              = optional(map(string))
  }))
}
