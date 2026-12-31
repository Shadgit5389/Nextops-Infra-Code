qa-rg = {
  qa = {
    name       = "rg-nextops-qa-shad"
    location   = "eastus"
    managed_by = "terraform"
  }
}

qa-stg = {
  qa = {
    stg_name                 = "qashadstg"
    resource_group_name      = "rg-nextops-qa-shad"
    location                 = "eastus"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    container_name           = "tfstate"
    container_access_type    = "private"
  }
}

qa-vnets = {
  qa = {
    name                = "vnet-nextops-qa-shad"
    location            = "eastus"
    resource_group_name = "rg-nextops-qa-shad"
    address_space       = ["10.20.0.0/16"]
  }
}

qa-subnets = {
  qa = {
    name                 = "snet-nextops-qa-shad"
    resource_group_name  = "rg-nextops-qa-shad"
    virtual_network_name = "vnet-nextops-qa-shad"
    address_prefixes     = ["10.20.1.0/24"]
  }
}

qa-pips = {
  qa = {
    name                = "pip-nextops-vm-qa-shad"
    resource_group_name = "rg-nextops-qa-shad"
    location            = "eastus"
    allocation_method   = "Static"
  }
}

qa-vms = {
  qa = {
    nic_name                  = "nic-nextops-vm-qa-shad"
    location                  = "eastus"
    resource_group_name       = "rg-nextops-qa-shad"
    subnet_name               = "snet-nextops-qa-shad"
    virtual_network_name      = "vnet-nextops-qa-shad"
    pip_name                  = "pip-nextops-vm-qa-shad"
    vm_name                   = "vm-nextops-qa-shad"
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