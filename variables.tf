variable "resource_group_name" {
  description = "The name of the resource group"
  type        = string
  default     = "015124-synapse-gwc-dev-rg"
}

variable "location" {
  description = "The Azure region to deploy resources"
  type        = string
  default     = "germanywestcentral"
}

variable "storage_account_name" {
  description = "The name of the Data Lake Gen2 storage account"
  type        = string
  default     = "stsynapsegwcdev01"
}

variable "synapse_workspace_name" {
  description = "The name of the Synapse workspace"
  type        = string
  default     = "syn-gwc-dev-01"
}

variable "sql_pool_name" {
  description = "The name of the Synapse SQL pool"
  type        = string
  default     = "sqlpool01"
}
