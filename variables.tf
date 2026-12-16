variable "log_analytics_storage_insights" {
  description = <<EOT
Map of log_analytics_storage_insights, attributes below
Required:
    - name
    - resource_group_name
    - storage_account_id
    - storage_account_key (or both of the two fields below)
    - storage_account_key_key_vault_id (with storage_account_key_key_vault_secret_name, reads storage_account_key from Key Vault instead)
    - storage_account_key_key_vault_secret_name (with storage_account_key_key_vault_id, reads storage_account_key from Key Vault instead)
    - workspace_id
Optional:
    - blob_container_names
    - table_names
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                                      = string
    resource_group_name                       = string
    storage_account_id                        = string
    storage_account_key                       = optional(string)
    storage_account_key_key_vault_id          = optional(string)
    storage_account_key_key_vault_secret_name = optional(string)
    workspace_id                              = string
    blob_container_names                      = optional(set(string))
    table_names                               = optional(set(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_storage_insights : (
        v.storage_account_key != null || (v.storage_account_key_key_vault_id != null && v.storage_account_key_key_vault_secret_name != null)
      )
    ])
    error_message = "must set storage_account_key, or both storage_account_key_key_vault_id and storage_account_key_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_storage_insights : (
        (v.storage_account_key_key_vault_id == null) == (v.storage_account_key_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both storage_account_key_key_vault_id and storage_account_key_key_vault_secret_name, or neither"
  }
}

