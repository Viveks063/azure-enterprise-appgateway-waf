resource "azurerm_application_gateway" "agw_enterprise_prod" {
  fips_enabled                      = false
  firewall_policy_id                = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-appgateway-waf-lab/providers/Microsoft.Network/applicationGatewayWebApplicationFirewallPolicies/waf-policy-enterprise"
  force_firewall_policy_association = false
  http2_enabled                     = true
  location                          = "centralindia"
  name                              = "agw-enterprise-prod"
  resource_group_name               = "rg-appgateway-waf-lab"
  tags                              = {}
  zones                             = ["1", "2", "3"]
  autoscale_configuration {
    max_capacity = 2
    min_capacity = 0
  }
  backend_address_pool {
    fqdns        = []
    ip_addresses = ["10.40.2.4", "10.40.2.5"]
    name         = "pool-enterprise-backend"
  }
  backend_address_pool {
    fqdns        = []
    ip_addresses = ["10.40.2.4"]
    name         = "pool-products"
  }
  backend_address_pool {
    fqdns        = []
    ip_addresses = ["10.40.2.5"]
    name         = "pool-orders"
  }
  backend_http_settings {
    affinity_cookie_name                 = null
    certificate_chain_validation_enabled = true
    cookie_based_affinity                = "Disabled"
    dedicated_backend_connection_enabled = false
    host_name                            = null
    name                                 = "settings-backend-http"
    path                                 = null
    pick_host_name_from_backend_address  = false
    port                                 = 80
    probe_name                           = "probe-backend-health"
    protocol                             = "Http"
    request_timeout                      = 20
    sni_name                             = null
    sni_validation_enabled               = true
    trusted_root_certificate_names       = []
    connection_draining {
      drain_timeout_sec = 30
      enabled           = true
    }
  }
  frontend_ip_configuration {
    name                            = "appGwPublicFrontendIpIPv4"
    private_ip_address_allocation   = "Dynamic"
    private_link_configuration_name = null
    public_ip_address_id            = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-appgateway-waf-lab/providers/Microsoft.Network/publicIPAddresses/pip-appgateway-prod"
    subnet_id                       = null
  }
  frontend_port {
    name = "port_443"
    port = 443
  }
  frontend_port {
    name = "port_80"
    port = 80
  }
  gateway_ip_configuration {
    name      = "appGatewayIpConfig"
    subnet_id = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-appgateway-waf-lab/providers/Microsoft.Network/virtualNetworks/vnet-appgateway-prod/subnets/snet-appgateway"
  }
  http_listener {
    firewall_policy_id             = null
    frontend_ip_configuration_name = "appGwPublicFrontendIpIPv4"
    frontend_port_name             = "port_443"
    host_name                      = null
    host_names                     = []
    name                           = "listener-https"
    protocol                       = "Https"
    require_sni                    = false
    ssl_certificate_name           = "cert-enterprise-tls"
    ssl_profile_name               = null
  }
  http_listener {
    firewall_policy_id             = null
    frontend_ip_configuration_name = "appGwPublicFrontendIpIPv4"
    frontend_port_name             = "port_80"
    host_name                      = null
    host_names                     = []
    name                           = "listener-http"
    protocol                       = "Http"
    require_sni                    = false
    ssl_certificate_name           = null
    ssl_profile_name               = null
  }
  probe {
    host                                      = "127.0.0.1"
    interval                                  = 10
    minimum_servers                           = 0
    name                                      = "probe-backend-health"
    path                                      = "/health"
    pick_host_name_from_backend_http_settings = false
    protocol                                  = "Http"
    proxy_protocol_header_enabled             = false
    timeout                                   = 5
    unhealthy_threshold                       = 3
    match {
      body        = null
      status_code = ["200"]
    }
  }
  redirect_configuration {
    include_path         = true
    include_query_string = true
    name                 = "redirect-http-to-https"
    redirect_type        = "Permanent"
    target_listener_name = "listener-https"
    target_url           = null
  }
  request_routing_rule {
    backend_address_pool_name   = null
    backend_http_settings_name  = null
    http_listener_name          = "listener-http"
    name                        = "rule-enterprise-http"
    priority                    = 100
    redirect_configuration_name = "redirect-http-to-https"
    rewrite_rule_set_name       = null
    rule_type                   = "Basic"
    url_path_map_name           = null
  }
  request_routing_rule {
    backend_address_pool_name   = null
    backend_http_settings_name  = null
    http_listener_name          = "listener-https"
    name                        = "rule-enterprise-https"
    priority                    = 110
    redirect_configuration_name = null
    rewrite_rule_set_name       = null
    rule_type                   = "PathBasedRouting"
    url_path_map_name           = "pathmap-enterprise"
  }
  sku {
    capacity = 0
    name     = "WAF_v2"
    tier     = "WAF_v2"
  }
  ssl_certificate {
    data                = null # sensitive
    key_vault_secret_id = null
    name                = "cert-enterprise-tls"
    password            = null # sensitive
  }
  url_path_map {
    default_backend_address_pool_name   = "pool-enterprise-backend"
    default_backend_http_settings_name  = "settings-backend-http"
    default_redirect_configuration_name = null
    default_rewrite_rule_set_name       = null
    name                                = "pathmap-enterprise"
    path_rule {
      backend_address_pool_name   = "pool-products"
      backend_http_settings_name  = "settings-backend-http"
      firewall_policy_id          = null
      name                        = "route-products"
      paths                       = ["/products"]
      redirect_configuration_name = null
      rewrite_rule_set_name       = null
    }
    path_rule {
      backend_address_pool_name   = "pool-orders"
      backend_http_settings_name  = "settings-backend-http"
      firewall_policy_id          = null
      name                        = "route-orders"
      paths                       = ["/orders"]
      redirect_configuration_name = null
      rewrite_rule_set_name       = null
    }
  }
}
