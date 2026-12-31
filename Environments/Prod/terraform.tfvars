prod-rg = {
  prod = {
    name       = "rg-nextops-prod-shad"
    location   = "eastus"
    managed_by = "terraform"
  }
}

prod-stg = {
  prod = {
    stg_name                 = "prodshadstg"
    resource_group_name      = "rg-nextops-prod-shad"
    location                 = "eastus"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    container_name           = "tfstate"
    container_access_type    = "private"
  }
}

prod-vnets = {
  prod = {
    name                = "vnet-nextops-prod-shad"
    location            = "eastus"
    resource_group_name = "rg-nextops-prod-shad"
    address_space       = ["10.30.0.0/16"]
  }
}

prod-subnets = {
  prod = {
    name                 = "snet-nextops-prod-shad"
    resource_group_name  = "rg-nextops-prod-shad"
    virtual_network_name = "vnet-nextops-prod-shad"
    address_prefixes     = ["10.30.1.0/24"]
  }
}

prod-pips = {
  prod = {
    name                = "pip-nextops-vm-prod-shad"
    resource_group_name = "rg-nextops-prod-shad"
    location            = "eastus"
    allocation_method   = "Static"
  }
}

prod-vms = {
  prod = {
    nic_name                  = "nic-nextops-vm-prod-shad"
    location                  = "eastus"
    resource_group_name       = "rg-nextops-prod-shad"
    subnet_name               = "snet-nextops-prod-shad"
    virtual_network_name      = "vnet-nextops-prod-shad"
    pip_name                  = "pip-nextops-vm-prod-shad"
    vm_name                   = "vm-nextops-prod-shad"
    vm_size                   = "Standard_DC1ds_v3"
    admin_username            = "shadadmin"
    admin_password            = "shad@123"
    disk_caching              = "ReadWrite"
    disk_storage_account_type = "Standard_LRS"
    image_publisher           = "Canonical"
    image_offer               = "ubuntu-24_04-lts"
    image_sku                 = "server"
    image_version             = "latest"

    # NOw, no need to hardcode below ids, because we are using data block
    # subnet_id = "/subscriptions/b5040829-6fb6-4806-92be-0a7f26fd8012/resourceGroups/Dev-shadRG1/providers/Microsoft.Network/virtualNetworks/Dev-shaniVnet/subnets/Dev-netflix-subnet"
    # pip_id = "/subscriptions/b5040829-6fb6-4806-92be-0a7f26fd8012/resourceGroups/Dev-shadRG1/providers/Microsoft.Network/publicIPAddresses/pip-frontend-vm"
  }
}