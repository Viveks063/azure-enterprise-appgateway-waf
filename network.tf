resource "azurerm_network_interface" "vm_backend_02886" {
  accelerated_networking_enabled = false
  auxiliary_mode                 = null
  auxiliary_sku                  = null
  dns_servers                    = []
  edge_zone                      = null
  internal_dns_name_label        = null
  ip_forwarding_enabled          = false
  location                       = "centralindia"
  name                           = "vm-backend-02886"
  resource_group_name            = "rg-appgateway-waf-lab"
  tags                           = {}
  ip_configuration {
    name                          = "ipconfig1"
    primary                       = true
    private_ip_address            = "10.40.2.5"
    private_ip_address_allocation = "Dynamic"
    private_ip_address_version    = "IPv4"
    public_ip_address_id          = null
    subnet_id                     = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-appgateway-waf-lab/providers/Microsoft.Network/virtualNetworks/vnet-appgateway-prod/subnets/snet-backend"
  }
}

resource "azurerm_public_ip" "pip_appgateway_prod" {
  allocation_method       = "Static"
  ddos_protection_mode    = "VirtualNetworkInherited"
  ddos_protection_plan_id = null
  domain_name_label       = null
  domain_name_label_scope = null
  edge_zone               = null
  idle_timeout_in_minutes = 4
  ip_tags                 = {}
  ip_version              = "IPv4"
  location                = "centralindia"
  name                    = "pip-appgateway-prod"
  public_ip_prefix_id     = null
  resource_group_name     = "rg-appgateway-waf-lab"
  reverse_fqdn            = null
  sku                     = "Standard"
  sku_tier                = "Regional"
  tags                    = {}
  zones                   = ["1", "2", "3"]
}

resource "azurerm_network_interface" "vm_backend_01480" {
  accelerated_networking_enabled = true
  auxiliary_mode                 = null
  auxiliary_sku                  = null
  dns_servers                    = []
  edge_zone                      = null
  internal_dns_name_label        = null
  ip_forwarding_enabled          = false
  location                       = "centralindia"
  name                           = "vm-backend-01480"
  resource_group_name            = "rg-appgateway-waf-lab"
  tags                           = {}
  ip_configuration {
    name                          = "ipconfig1"
    primary                       = true
    private_ip_address            = "10.40.2.4"
    private_ip_address_allocation = "Dynamic"
    private_ip_address_version    = "IPv4"
    public_ip_address_id          = null
    subnet_id                     = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-appgateway-waf-lab/providers/Microsoft.Network/virtualNetworks/vnet-appgateway-prod/subnets/snet-backend"
  }
}

resource "azurerm_virtual_network" "vnet_appgateway_prod" {
  address_space                  = ["10.40.0.0/16"]
  bgp_community                  = null
  dns_servers                    = []
  edge_zone                      = null
  location                       = "centralindia"
  name                           = "vnet-appgateway-prod"
  private_endpoint_vnet_policies = "Disabled"
  resource_group_name            = "rg-appgateway-waf-lab"
  subnet = [{
    id                                            = null
    address_prefixes                              = ["10.40.1.0/24"]
    default_outbound_access_enabled               = false
    delegation                                    = []
    name                                          = "snet-appgateway"
    private_endpoint_network_policies             = "Disabled"
    private_link_service_network_policies_enabled = true
    route_table_id                                = null
    security_group                                = null
    service_endpoint_policy_ids                   = []
    service_endpoints                             = []
    }, {
    id                                            = null
    address_prefixes                              = ["10.40.2.0/24"]
    default_outbound_access_enabled               = false
    delegation                                    = []
    name                                          = "snet-backend"
    private_endpoint_network_policies             = "Disabled"
    private_link_service_network_policies_enabled = true
    route_table_id                                = null
    security_group                                = "/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-appgateway-waf-lab/providers/Microsoft.Network/networkSecurityGroups/nsg-appgateway-backend"
    service_endpoint_policy_ids                   = []
    service_endpoints                             = []
  }]
  tags = {}
}
