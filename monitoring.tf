resource "azurerm_log_analytics_workspace" "law_enterprise_security" {
  lifecycle {
    ignore_changes = [local_authentication_enabled]
  }
  allow_resource_only_permissions         = true
  cmk_for_query_forced                    = false
  daily_quota_gb                          = -1
  data_collection_rule_id                 = null
  immediate_data_purge_on_30_days_enabled = false
  internet_ingestion_enabled              = true
  internet_query_enabled                  = true
  location                                = "centralindia"
  name                                    = "law-enterprise-security"
  reservation_capacity_in_gb_per_day      = null
  resource_group_name                     = "rg-appgateway-waf-lab"
  retention_in_days                       = 30
  sku                                     = "PerGB2018"
  tags                                    = {}
}
