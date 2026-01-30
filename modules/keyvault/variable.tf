variable "kvs" {
  type = map(object({
    kv_name  = string
    location = string
    rg_name  = string
    tags     = optional(map(string))
  }))
}
