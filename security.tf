resource "azurerm_web_application_firewall_policy" "waf_policy_enterprise" {
  location            = "centralindia"
  name                = "waf-policy-enterprise"
  resource_group_name = "rg-appgateway-waf-lab"
  tags                = {}
  managed_rules {
    managed_rule_set {
      type    = "Microsoft_DefaultRuleSet"
      version = "2.2"
    }
    managed_rule_set {
      type    = "Microsoft_BotManagerRuleSet"
      version = "1.1"
    }
  }
  policy_settings {
    enabled                                   = true
    file_upload_enforcement                   = true
    file_upload_limit_in_mb                   = 1
    js_challenge_cookie_expiration_in_minutes = 30
    max_request_body_size_in_kb               = 128
    mode                                      = "Prevention"
    request_body_check                        = true
    request_body_enforcement                  = true
    request_body_inspect_limit_in_kb          = 128
  }
}

resource "azurerm_network_security_group" "nsg_appgateway_backend" {
  location            = "centralindia"
  name                = "nsg-appgateway-backend"
  resource_group_name = "rg-appgateway-waf-lab"
  security_rule = [{
    access                                     = "Allow"
    description                                = ""
    destination_address_prefix                 = "10.40.2.0/24"
    destination_address_prefixes               = []
    destination_application_security_group_ids = []
    destination_port_range                     = "80"
    destination_port_ranges                    = []
    direction                                  = "Inbound"
    name                                       = "Allow-AppGateway-HTTP"
    priority                                   = 100
    protocol                                   = "Tcp"
    source_address_prefix                      = "10.40.1.0/24"
    source_address_prefixes                    = []
    source_application_security_group_ids      = []
    source_port_range                          = "*"
    source_port_ranges                         = []
    }, {
    access                                     = "Deny"
    description                                = ""
    destination_address_prefix                 = "*"
    destination_address_prefixes               = []
    destination_application_security_group_ids = []
    destination_port_range                     = "*"
    destination_port_ranges                    = []
    direction                                  = "Inbound"
    name                                       = "Deny-All-Other-Inbound"
    priority                                   = 200
    protocol                                   = "*"
    source_address_prefix                      = "*"
    source_address_prefixes                    = []
    source_application_security_group_ids      = []
    source_port_range                          = "*"
    source_port_ranges                         = []
  }]
  tags = {}
}
