resource "azurerm_linux_virtual_machine" "vm_backend_01" {
  admin_password                                         = null # sensitive
  admin_username                                         = "azureuser"
  allow_extension_operations                             = true
  availability_set_id                                    = null
  bypass_platform_safety_checks_on_user_schedule_enabled = false
  capacity_reservation_group_id                          = null
  computer_name                                          = "vm-backend-01"
  custom_data                                            = null # sensitive
  dedicated_host_group_id                                = null
  dedicated_host_id                                      = null
  disable_password_authentication                        = true
  disk_controller_type                                   = "SCSI"
  edge_zone                                              = null
  encryption_at_host_enabled                             = false
  eviction_policy                                        = null
  extensions_time_budget                                 = "PT1H30M"
  license_type                                           = null
  location                                               = "centralindia"
  max_bid_price                                          = -1
  name                                                   = "vm-backend-01"
  network_interface_ids                                  = ["/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-appgateway-waf-lab/providers/Microsoft.Network/networkInterfaces/vm-backend-01480"]
  patch_assessment_mode                                  = "ImageDefault"
  patch_mode                                             = "ImageDefault"
  priority                                               = "Regular"
  provision_vm_agent                                     = true
  proximity_placement_group_id                           = null
  reboot_setting                                         = null
  resource_group_name                                    = "RG-APPGATEWAY-WAF-LAB"
  secure_boot_enabled                                    = false
  size                                                   = "Standard_B2ats_v2"
  source_image_id                                        = null
  tags                                                   = {}
  user_data                                              = null
  virtual_machine_scale_set_id                           = null
  vtpm_enabled                                           = false
  zone                                                   = null
  additional_capabilities {
    hibernation_enabled = false
    ultra_ssd_enabled   = false
  }
  admin_ssh_key {
    public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQCrH1JuZAPinZKwVNZvkVKfgEP+Qpo1OPqocdfQY9bQD8a4a1mMUc4nrHk6NgvfGwh2iRojH0bjaorKff7A8jV3inaXA4K63rdE0/i9ZxsBI1yaKNfEIbYAdkW6h7I1+u5HoDIs79jQ2afEcvv7wWzMN30Kb4PScSbYs0OnEDE7QdsAumN4KBYo4mg5Em9d1z0LgplVxyr9Hte2MLE+z/1JmFUFRLBQaMRv0EJ6FXUDIclmUBeBAirvF4nQSynIbJ3rDPlS4CTKOzO/cpiKJiJvCJlxrcJJUWYB8UrVIWPxbNruJwnFbMCzCy/IGh+SXY0AGS+cCLy04MtdvdA/YiEuI0Sw1A0wBwoOnJGp5aonGIVbDLQRa29p7sBrvJgmXhqAuEaOuGsePm1swUDQqvnyaANK9NghAukRTpsWVfDdX0B10xCaxndrnMB+9K0wf61a7atDTVN+nPAfrioQg05c17ezUOXU0iGRziLYpIqMVXeFuya6h7tILJVpYK3kHvE= generated-by-azure"
    username   = "azureuser"
  }
  boot_diagnostics {
    storage_account_uri = null
  }
  os_disk {
    caching                          = "ReadWrite"
    disk_encryption_set_id           = null
    disk_size_gb                     = 30
    name                             = "vm-backend-01_disk1_cb87fa6f92f54f85a50bfac975aa3b2f"
    secure_vm_disk_encryption_set_id = null
    security_encryption_type         = null
    storage_account_type             = "StandardSSD_LRS"
    write_accelerator_enabled        = false
  }
  source_image_reference {
    offer     = "ubuntu-24_04-lts"
    publisher = "canonical"
    sku       = "server"
    version   = "latest"
  }
}

resource "azurerm_linux_virtual_machine" "vm_backend_02" {
  admin_password                                         = null # sensitive
  admin_username                                         = "azureuser"
  allow_extension_operations                             = true
  availability_set_id                                    = null
  bypass_platform_safety_checks_on_user_schedule_enabled = false
  capacity_reservation_group_id                          = null
  computer_name                                          = "vm-backend-02"
  custom_data                                            = null # sensitive
  dedicated_host_group_id                                = null
  dedicated_host_id                                      = null
  disable_password_authentication                        = true
  disk_controller_type                                   = "SCSI"
  edge_zone                                              = null
  encryption_at_host_enabled                             = false
  eviction_policy                                        = null
  extensions_time_budget                                 = "PT1H30M"
  license_type                                           = null
  location                                               = "centralindia"
  max_bid_price                                          = -1
  name                                                   = "vm-backend-02"
  network_interface_ids                                  = ["/subscriptions/3557559e-d48f-4bfc-afd5-a7e6be284fc8/resourceGroups/rg-appgateway-waf-lab/providers/Microsoft.Network/networkInterfaces/vm-backend-02886"]
  patch_assessment_mode                                  = "ImageDefault"
  patch_mode                                             = "ImageDefault"
  priority                                               = "Regular"
  provision_vm_agent                                     = true
  proximity_placement_group_id                           = null
  reboot_setting                                         = null
  resource_group_name                                    = "rg-appgateway-waf-lab"
  secure_boot_enabled                                    = false
  size                                                   = "Standard_B2ats_v2"
  source_image_id                                        = null
  tags                                                   = {}
  user_data                                              = null
  virtual_machine_scale_set_id                           = null
  vtpm_enabled                                           = false
  zone                                                   = null
  additional_capabilities {
    hibernation_enabled = false
    ultra_ssd_enabled   = false
  }
  admin_ssh_key {
    public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQDM3e3fBIEi2WTPlJOY7bq+6rIs6altC53SsyUqPE9tc69xLysYbRLEsLm7yc51BuHRkAyOjMq//1OMIMPWCCAnENObx+ixBmCY+Ubo8qu8c5RhRKssOjt4Q5yrhP1rWuDiLs854pt9kefdn1Oscn0/T5cwlUXFfgv0ChtZcnL/GK6BOYNYfgParxOclArMnB/Fx5b217ZFxhmkhq/uTUmART0nTbRP/gAUMGtManAElaFaJcWmuumKJjyaxXR5pC0jOvM5D6ZPdxmmB3ODDi5ZVbJzGYbVQk41Cl+qywfJ9hBjykVJfuQsiqK9WxppsytIIYs3/cDgxXVLc0tWaRg67ykqQXawMzaJX6SLb6tkUbYyv3GrR+gLicfI/bdgsYDFEPSg4yiSSlSQCudRQy+AtsBni7ReK4llh7KXS2x3Rep8j6z25acupPq7cUXlJgYdM7zCr9IxCCIvM/5AmvydEuoHDUIn9MB3tfovy0MYHzldxOkwMjM5f5WerJr5jG0= generated-by-azure"
    username   = "azureuser"
  }
  boot_diagnostics {
    storage_account_uri = null
  }
  os_disk {
    caching                          = "ReadWrite"
    disk_encryption_set_id           = null
    disk_size_gb                     = 30
    name                             = "vm-backend-02_OsDisk_1_f589ae3979a540479214d21ad0f1ad38"
    secure_vm_disk_encryption_set_id = null
    security_encryption_type         = null
    storage_account_type             = "StandardSSD_LRS"
    write_accelerator_enabled        = false
  }
  source_image_reference {
    offer     = "ubuntu-24_04-lts"
    publisher = "canonical"
    sku       = "server"
    version   = "latest"
  }
}
