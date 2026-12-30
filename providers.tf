terraform {
  required_version = ">= 1.10"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}
provider "azurerm" {
  features {}
  subscription_id                 = "3557559e-d48f-4bfc-afd5-a7e6be284fc8"
  resource_provider_registrations = "none"
}
