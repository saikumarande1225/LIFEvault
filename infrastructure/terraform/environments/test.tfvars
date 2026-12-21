environment                           = "test"
location                              = "centralindia"
app_service_sku                       = "B1"
postgres_sku_name                     = "B_Standard_B1ms"
postgres_storage_mb                   = 32768
postgres_backup_retention_days        = 7
postgres_geo_redundant_backup_enabled = false
postgres_zone_redundant_ha_enabled    = false
storage_replication_type              = "LRS"
blob_soft_delete_days                 = 14
key_vault_soft_delete_days            = 90
log_analytics_retention_days          = 30
log_analytics_daily_quota_gb          = 1

# Supply name_suffix, OIDC authority/audience, and optional Entra admin
# identity via untracked local variable input or environment variables.
