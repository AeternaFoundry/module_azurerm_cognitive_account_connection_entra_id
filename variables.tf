variable "cognitive_account_connection_entra_ids" {
  description = <<EOT
Map of cognitive_account_connection_entra_ids, attributes below
Required:
    - category
    - cognitive_account_id
    - name
    - target
Optional:
    - metadata
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    category             = string
    cognitive_account_id = string
    name                 = string
    target               = string
    metadata             = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.cognitive_account_connection_entra_ids : (
        can(regex("^[a-zA-Z0-9][a-zA-Z0-9_-]{2,32}$", v.name))
      )
    ])
    error_message = "`name` must be between 3 and 33 characters long, start with an alphanumeric character, and contain only alphanumeric characters, dashes(-) or underscores(_)."
  }
  validation {
    condition = alltrue([
      for k, v in var.cognitive_account_connection_entra_ids : (
        contains(["AIServices", "ApiManagement", "AppConfig", "AzureOpenAI", "AzureStorageAccount", "CognitiveService", "CognitiveSearch", "CosmosDb", "Databricks", "ManagedOnlineEndpoint", "MicrosoftFabric", "Sharepoint"], v.category)
      )
    ])
    error_message = "must be one of: AIServices, ApiManagement, AppConfig, AzureOpenAI, AzureStorageAccount, CognitiveService, CognitiveSearch, CosmosDb, Databricks, ManagedOnlineEndpoint, MicrosoftFabric, Sharepoint"
  }
  validation {
    condition = alltrue([
      for k, v in var.cognitive_account_connection_entra_ids : (
        length(v.target) > 0
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

