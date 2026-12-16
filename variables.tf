variable "resource_deployment_script_azure_clis" {
  description = <<EOT
Map of resource_deployment_script_azure_clis, attributes below
Required:
    - location
    - name
    - resource_group_name
    - retention_interval
    - version
Optional:
    - cleanup_preference
    - command_line
    - force_update_tag
    - primary_script_uri
    - script_content
    - supporting_script_uris
    - tags
    - timeout
    - container (block):
        - container_group_name (optional)
    - environment_variable (block):
        - name (required)
        - secure_value (optional)
        - value (optional)
    - identity (block):
        - identity_ids (required)
        - type (required)
    - storage_account (block):
        - key (required)
        - name (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    location               = string
    name                   = string
    resource_group_name    = string
    retention_interval     = string
    version                = string
    cleanup_preference     = optional(string)
    command_line           = optional(string)
    force_update_tag       = optional(string)
    primary_script_uri     = optional(string)
    script_content         = optional(string)
    supporting_script_uris = optional(list(string))
    tags                   = optional(map(string))
    timeout                = optional(string)
    container = optional(object({
      container_group_name = optional(string)
    }))
    environment_variable = optional(list(object({
      name         = string
      secure_value = optional(string)
      value        = optional(string)
    })))
    identity = optional(object({
      identity_ids = set(string)
      type         = string
    }))
    storage_account = optional(object({
      key  = string
      name = string
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.resource_deployment_script_azure_clis : (
        can(regex("^[a-zA-Z0-9_()-.]{0,259}[a-zA-Z0-9_()-]$", v.name))
      )
    ])
    error_message = "The name length must be from 1 to 260 characters. The name can only contain alphanumeric, underscore, parentheses, hyphen and period, and it cannot end with a period."
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_deployment_script_azure_clis : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_deployment_script_azure_clis : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_deployment_script_azure_clis : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_deployment_script_azure_clis : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_deployment_script_azure_clis : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_deployment_script_azure_clis : (
        v.command_line == null || (length(v.command_line) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_deployment_script_azure_clis : (
        v.cleanup_preference == null || (contains(["Always", "OnExpiration", "OnSuccess"], v.cleanup_preference))
      )
    ])
    error_message = "must be one of: \"Always\", \"OnExpiration\", \"OnSuccess\""
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_deployment_script_azure_clis : (
        v.container == null || (v.container.container_group_name == null || (length(v.container.container_group_name) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_deployment_script_azure_clis : (
        v.environment_variable == null || alltrue([for item in v.environment_variable : (length(item.name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_deployment_script_azure_clis : (
        v.environment_variable == null || alltrue([for item in v.environment_variable : (item.secure_value == null || (length(item.secure_value) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_deployment_script_azure_clis : (
        v.environment_variable == null || alltrue([for item in v.environment_variable : (item.value == null || (length(item.value) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_deployment_script_azure_clis : (
        v.force_update_tag == null || (length(v.force_update_tag) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_deployment_script_azure_clis : (
        v.identity == null || (contains(["UserAssigned"], v.identity.type))
      )
    ])
    error_message = "must be one of: \"UserAssigned\""
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_deployment_script_azure_clis : (
        v.identity == null || (alltrue([for x in v.identity.identity_ids : can(regex("^(/[^/]+/[^/]+)+$", x))]))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_deployment_script_azure_clis : (
        v.primary_script_uri == null || (length(v.primary_script_uri) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_deployment_script_azure_clis : (
        v.script_content == null || (length(v.script_content) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_deployment_script_azure_clis : (
        v.storage_account == null || (length(v.storage_account.key) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_deployment_script_azure_clis : (
        v.storage_account == null || (length(v.storage_account.name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_deployment_script_azure_clis : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 5 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

