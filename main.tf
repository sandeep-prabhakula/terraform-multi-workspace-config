provider "azurerm" {
  
}
variable "storageAccountName" {
  description = "value"
  type = map(string)

  default = {
    "dev" = "max3storageaccdev"
    "prod" = "max3storageaccprod"
  }
}
variable "rgName" {
  description = "value"
  type = map(string)

  default = {
    "dev" = "sandeepDEV"
    "prod" = "sandeepPROD"
  }
}
variable "accountReplicationType" {
  description = "value"
  type = map(string)

  default = {
    "dev" = "LRS"
    "prod" = "ZRS"
  }
}

variable "accountTier" {
  description = "value"
  type = map(string)

  default = {
    "dev" = "Standard"
    "prod" = "Premium"
  }
}

module "myStorageAccount"{
  source = "./modules/storageAccount"
  rgName = lookup(var.rgName,terraform.workspace,"sandeepDEV")
  location = "Central India"
  containerName = "backend"
  storageAccName = lookup(var.storageAccountName,terraform.workspace,"max3storageaccdev")
  accountTier = lookup(var.accountTier,terraform.workspace,"Standard")
  accountReplicationType = lookup(var.accountReplicationType,terraform.workspace,"LRS")
}