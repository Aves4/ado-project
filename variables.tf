variable "infra" {
    type = object({
      resource_group_name = string
      location = string
      storage_account_name = string
      account_tier = string
      account_replication_type = string
      environment = string
    })
}