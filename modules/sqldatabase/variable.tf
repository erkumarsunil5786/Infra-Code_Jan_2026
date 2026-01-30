variable "databases" {
  type = map(object({
    server_name    = string
    rg_name        = string
    location       = string
    admin_login    = string
    admin_password = string
    db_name        = string
    tags           = optional(map(string))
  }))
}
