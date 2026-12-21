environment                           = "prod"
location                              = "centralindia"
app_service_sku                       = "P1v3"
postgres_sku_name                     = "GP_Standard_D2s_v3"
postgres_storage_mb                   = 131072
postgres_backup_retention_days        = 35
postgres_geo_redundant_backup_enabled = false
postgres_zone_redundant_ha_enabled    = true
postgres_standby_availability_zone    = "2"
storage_replication_type              = "ZRS"
blob_soft_delete_days                 = 30
key_vault_soft_delete_days            = 90
log_analytics_retention_days          = 90
log_analytics_daily_quota_gb          = 5

# Production requires an approved OIDC provider, an Entra administrator
# group, data-residency/retention approval, protected remote state, and
# separately reviewed capacity/cost sizing before any apply.
