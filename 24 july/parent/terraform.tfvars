khan1 = {
  rg1 = {
    name     = "rg1"
    location = "eastus"
  }
  rg2 = {
    name     = git status
    location = "eastus"
}
}
khan2 = {
  vnet1 = {
    name                = "vnet-khan"
    location            = "westus"
    resource_group_name = "rg-khan"
    address_space       = ["10.0.0.0/16"]
  }
}

khan3 = {
  snet1 = {
    name                 = "frontend-subnet"
    resource_group_name  = "rg-khan"
    virtual_network_name = "vnet-khan"
    address_prefixes     = ["10.0.1.0/24"]
  }

  snet2 = {
    name                 = "backend-subnet"
    resource_group_name  = "rg-khan"
    virtual_network_name = "vnet-khan"
    address_prefixes     = ["10.0.2.0/24"]
  }
}

khan4 = {
  pip1 = {
    name                = "frontend-ip"
    resource_group_name = "rg-khan"
    location            = "west us"
    allocation_method   = "Static"
  }

  pip2 = {
    name                = "backend-ip"
    resource_group_name = "rg-khan"
    location            = "west us"
    allocation_method   = "Static"
  }
}

khan5 = {
  nic1 = {
    subnet-name                   = "frontend-subnet"
    vnet-name                     = "vnet-khan"
    rgname                        = "rg-khan"
    pip-name                      = "frontend-ip"
    nic-name                      = "frontend-nic"
    location                      = "westus"
    private_ip_address_allocation = "Dynamic"
  }

  nic2 = {
    subnet-name                   = "backend-subnet"
    vnet-name                     = "vnet-khan"
    rgname                        = "rg-khan"
    pip-name                      = "backend-ip"
    nic-name                      = "backend-nic"
    location                      = "westus"
    private_ip_address_allocation = "Dynamic"
  }
}

khan6 = {
  vm1 = {
    nic-name             = "frontend-nic"
    rg-name              = "rg-khan"
    vm-name              = "frontend-vm"
    location             = "westus"
    size                 = "Standard_D2_v3"
    admin_username       = "adminuser"
    admin_password       = "aA@123456789"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    publisher            = "Canonical"
    offer                = "0001-com-ubuntu-server-jammy"
    sku                  = "22_04-lts"
    version              = "latest"

  }

  vm2 = {
    nic-name             = "backend-nic"
    rg-name              = "rg-khan"
    vm-name              = "backend-vm"
    location             = "westus"
    size                 = "Standard_D2_v3"
    admin_username       = "adminuser"
    admin_password       = "aA@123456789"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    publisher            = "Canonical"
    offer                = "0001-com-ubuntu-server-jammy"
    sku                  = "22_04-lts"
    version              = "latest"

  }
}