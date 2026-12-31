dev-rg = {
  dev = {
    name       = "rg-nextops-dev-shad"
    location   = "eastus"
    managed_by = "terraform"
  }
}

dev-stg = {
  dev = {
    stg_name                 = "devshadstg"
    resource_group_name      = "rg-nextops-dev-shad"
    location                 = "eastus"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    container_name           = "tfstate"
    container_access_type    = "private"
  }
}

dev-vnets = {
  dev = {
    name                = "vnet-nextops-dev-shad"
    location            = "eastus"
    resource_group_name = "rg-nextops-dev-shad"
    address_space       = ["10.10.0.0/16"]
  }
}

dev-subnets = {
  dev = {
    name                 = "snet-nextops-dev-shad"
    resource_group_name  = "rg-nextops-dev-shad"
    virtual_network_name = "vnet-nextops-dev-shad"
    address_prefixes     = ["10.10.1.0/24"]
  }
}

dev-pips = {
  dev = {
    name                = "pip-nextops-vm-dev-shad"
    resource_group_name = "rg-nextops-dev-shad"
    location            = "eastus"
    allocation_method   = "Static"
  }
}

dev-vms = {
  dev = {
    nic_name                  = "nic-nextops-vm-dev-shad"
    location                  = "eastus"
    resource_group_name       = "rg-nextops-dev-shad"
    subnet_name               = "snet-nextops-dev-shad"
    virtual_network_name      = "vnet-nextops-dev-shad"
    pip_name                  = "pip-nextops-vm-dev-shad"
    vm_name                   = "vm-nextops-dev-shad"
    vm_size                   = "Standard_D2s_v4"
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
