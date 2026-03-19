
terraform {
  backend "azurerm" {
    storage_account_name = "max3storageaccterraform"
    container_name = "backend"
    key = "terraform.tfstate"
    resource_group_name = "sandeepTerraformStateManagement"
  }
}