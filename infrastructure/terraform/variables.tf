variable "subscription_id" {
  description = "Azure subscription ID. May be supplied with ARM_SUBSCRIPTION_ID instead."
  type        = string
  default     = null
  nullable    = true
}

variable "environment" {
  description = "Deployment environment; each value must use its own Terraform workspace and remote state key."
  type        = string

  validation {
    condition     = contains(["dev", "test", "prod"], var.environment)
    error_message = "environment must be dev, test, or prod."
  }
}

variable "location" {
  description = "Azure region for this environment."
  type        = string
  default     = "centralindia"
}

variable "name_suffix" {
  description = "4-8 lowercase alphanumeric characters to make globally unique resource names."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]{4,8}$", var.name_suffix))
    error_message = "name_suffix must contain 4-8 lowercase letters or digits."
  }
}

variable "oidc_authority" {
  description = "HTTPS OIDC authority used by the API to validate access tokens."
  type        = string

  validation {
    condition     = can(regex("^https://", var.oidc_authority))
    error_message = "oidc_authority must use HTTPS."
  }
}

variable "oidc_audience" {
  description = "Expected API audience claim for validated access tokens."
  type        = string
}

variable "postgres_admin_object_id" {
  description = "Microsoft Entra object ID for a controlled PostgreSQL administrator; leave null to configure it separately after creation."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.postgres_admin_object_id == null || can(regex("^[0-9a-fA-F-]{36}$", var.postgres_admin_object_id))
    error_message = "postgres_admin_object_id must be a GUID or null."
  }
}

variable "postgres_admin_principal_name" {
  description = "Display name of the Entra administrator object; required when postgres_admin_object_id is set."
  type        = string
  default     = null
  nullable    = true
}

variable "subnet_address_prefixes" {
  description = "Non-overlapping address prefixes for the app, PostgreSQL, and private endpoint subnets."
  type = object({
    app_integration   = string
    postgres          = string
    private_endpoints = string
  })
  default = {
    app_integration   = "10.40.0.0/24"
    postgres          = "10.40.1.0/24"
    private_endpoints = "10.40.2.0/24"
  }
}

variable "vnet_address_space" {
  description = "Environment VNet CIDR; coordinate it with the subnet prefixes and any connected networks."
  type        = list(string)
  default     = ["10.40.0.0/16"]
}

variable "app_service_sku" {
  description = "Linux App Service plan SKU for this environment."
  type        = string
  default     = "B1"
}

variable "postgres_sku_name" {
  description = "PostgreSQL Flexible Server compute SKU for this environment."
  type        = string
  default     = "B_Standard_B1ms"
}

variable "postgres_storage_mb" {
  description = "PostgreSQL storage allocation in MB."
  type        = number
  default     = 32768

  validation {
    condition     = var.postgres_storage_mb >= 32768
    error_message = "PostgreSQL storage must be at least 32768 MB."
  }
}

variable "postgres_backup_retention_days" {
  description = "PostgreSQL point-in-time recovery retention (7-35 days)."
  type        = number
  default     = 7

  validation {
    condition     = var.postgres_backup_retention_days >= 7 && var.postgres_backup_retention_days <= 35
    error_message = "PostgreSQL backup retention must be between 7 and 35 days."
  }
}

variable "postgres_geo_redundant_backup_enabled" {
  description = "Enable geo-redundant PostgreSQL backups; requires data-residency approval."
  type        = bool
  default     = false
}

variable "postgres_zone_redundant_ha_enabled" {
  description = "Enable zone-redundant PostgreSQL high availability."
  type        = bool
  default     = false
}

variable "postgres_standby_availability_zone" {
  description = "Standby availability zone when zone-redundant PostgreSQL HA is enabled."
  type        = string
  default     = "2"
}

variable "storage_replication_type" {
  description = "Storage account replication type."
  type        = string
  default     = "LRS"

  validation {
    condition     = contains(["LRS", "ZRS"], var.storage_replication_type)
    error_message = "storage_replication_type must be LRS or ZRS; geo-replication requires a separate data-residency decision."
  }
}

variable "blob_soft_delete_days" {
  description = "Retention window for deleted blobs and containers."
  type        = number
  default     = 14

  validation {
    condition     = var.blob_soft_delete_days >= 1 && var.blob_soft_delete_days <= 365
    error_message = "blob_soft_delete_days must be between 1 and 365."
  }
}

variable "key_vault_soft_delete_days" {
  description = "Retention window for deleted Key Vault objects."
  type        = number
  default     = 90

  validation {
    condition     = var.key_vault_soft_delete_days >= 7 && var.key_vault_soft_delete_days <= 90
    error_message = "key_vault_soft_delete_days must be between 7 and 90."
  }
}

variable "log_analytics_retention_days" {
  description = "Log Analytics retention period (30-730 days)."
  type        = number
  default     = 30

  validation {
    condition     = var.log_analytics_retention_days >= 30 && var.log_analytics_retention_days <= 730
    error_message = "log_analytics_retention_days must be between 30 and 730."
  }
}

variable "log_analytics_daily_quota_gb" {
  description = "Maximum daily Log Analytics ingestion in GB."
  type        = number
  default     = 1

  validation {
    condition     = var.log_analytics_daily_quota_gb > 0
    error_message = "log_analytics_daily_quota_gb must be greater than zero."
  }
}

variable "tags" {
  description = "Additional resource tags."
  type        = map(string)
  default     = {}
}
