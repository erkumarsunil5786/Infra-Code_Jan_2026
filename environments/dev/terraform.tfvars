rgs = {
  rg1 = {
    rg_name  = "dev-todoapp-rg"
    location = "canada central"
    tags = {
      env   = "dev"
      owner = "myself"
    }
  }
}
stgs = {
  stg1 = {
    stg_name                 = "todoappstgact20261"
    rg_name                  = "dev-todoapp-rg"
    location                 = "canada central"
    account_tier             = "Standard"
    account_replication_type = "GRS"
    tags = {
      env   = "dev"
      owner = "myself"
    }
  }
}
pips = {
  # pip1 = {
  #   pip_name          = "dev-frontend_pip"
  #   rg_name           = "dev-todoapp-rg"
  #   location          = "canada central"
  #   allocation_method = "Static"
  #   tags = {
  #     env   = "dev"
  #     owner = "myself"
  #   }
  # }
  # pip2 = {
  #   pip_name          = "dev-backend_pip"
  #   rg_name           = "dev-todoapp-rg"
  #   location          = "canada central"
  #   allocation_method = "Static"
  #   tags = {
  #     env   = "dev"
  #     owner = "myself"
  #   }
  # }
  pip3 = {
    pip_name          = "bastionhosts_pip"
    rg_name           = "dev-todoapp-rg"
    location          = "canada central"
    allocation_method = "Static"
    tags = {
      env   = "dev"
      owner = "myself"
    }
  }
  pip4 = {
    pip_name          = "frontend-appgatway-one-pip"
    rg_name           = "dev-todoapp-rg"
    location          = "canada central"
    allocation_method = "Static"
    tags = {
      env   = "dev"
      owner = "myself"
    }
  }
}
vnets = {
  vnet1 = {
    vnet_name     = "dev-todo-vnet"
    location      = "canada central"
    rg_name       = "dev-todoapp-rg"
    address_space = ["10.0.0.0/16"]
    tags = {
      env   = "dev"
      owner = "myself"
    }
  }
}

subnets = {
  subnet1 = {
    subnet_name      = "dev-frontend_subnet"
    rg_name          = "dev-todoapp-rg"
    vnet_name        = "dev-todo-vnet"
    address_prefixes = ["10.0.2.0/24"]
  }

  subnet2 = {
    subnet_name      = "dev-backend_subnet"
    rg_name          = "dev-todoapp-rg"
    vnet_name        = "dev-todo-vnet"
    address_prefixes = ["10.0.3.0/24"]
  }

  subnet3 = {
    subnet_name      = "dev-vmss_subnet"
    rg_name          = "dev-todoapp-rg"
    vnet_name        = "dev-todo-vnet"
    address_prefixes = ["10.0.4.0/24"]
  }
  subnet4 = {
    subnet_name      = "AzureBastionSubnet"
    rg_name          = "dev-todoapp-rg"
    vnet_name        = "dev-todo-vnet"
    address_prefixes = ["10.0.1.0/26"]
  }
  subnet5 = {
    subnet_name      = "AzureApplicationGatewaySubnet"
    rg_name          = "dev-todoapp-rg"
    vnet_name        = "dev-todo-vnet"
    address_prefixes = ["10.0.5.0/24"]
  }
}
databases = {
  database1 = {
    server_name    = "dev-todo-dbserver"
    rg_name        = "dev-todoapp-rg"
    location       = "canada central"
    admin_login    = "sunil5786"
    admin_password = "qwer@20269090"
    db_name        = "dev-todo-db"
    tags = {
      env   = "dev"
      owner = "myself"
    }
  }
}

# vms = {
#   vm1 = {
#     vm_name     = "dev-frontendvm"
#     rg_name     = "dev-todoapp-rg"
#     location    = "canada central"
#     nic_name    = "dev-frontendvm_nic"
#     vm_size     = "Standard_D2s_v3" #"Standard_F2"
#     vm-username = "sunil5786"
#     vm-password = "qwer@20269090"
#     subnet_name = "dev-frontend_subnet"
#     vnet_name   = "dev-todo-vnet"
#     pip_name    = "dev-frontend_pip"
#     tags = {
#       env   = "dev"
#       owner = "myself"
#     }
#     source_image_reference = {
#       publisher = "Canonical"
#       offer     = "0001-com-ubuntu-server-jammy"
#       sku       = "22_04-lts"
#       version   = "latest"

#     }
#   }
#   vm2 = {
#     vm_name     = "dev-backendvm"
#     rg_name     = "dev-todoapp-rg"
#     location    = "canada central"
#     nic_name    = "dev-backendvm_nic"
#     vm_size     = "Standard_D2s_v3" #"Standard_F2"
#     vm-username = "sunil5786"
#     vm-password = "qwer@20269090"
#     subnet_name = "dev-backend_subnet"
#     vnet_name   = "dev-todo-vnet"
#     pip_name    = "dev-backend_pip"
#     tags = {
#       env   = "dev"
#       owner = "myself"
#     }
#     source_image_reference = {
#       publisher = "Canonical"
#       offer     = "0001-com-ubuntu-server-jammy"
#       sku       = "22_04-lts"
#       version   = "latest"

#     }
#   }
# }

vmsss = {
  vmss1 = {
    vmss_name   = "vmss-dev-01"
    rg_name     = "dev-todoapp-rg"
    location    = "canada central"
    sku         = "Standard_D2s_v3"
    instances   = 2
    subnet_name = "dev-vmss_subnet"
    vnet_name   = "dev-todo-vnet"

    vmss_username = "sunil5786"
    vmss_password = "Qwer@202690"

    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }

    network_interface = {
      name    = "vmss-nic"
      primary = true

      ip_configuration = {
        name = "internal"
      }
    }

    tags = {
      env   = "dev"
      owner = "myself"
    }
  }
}
kvs = {
  kv1 = {
    kv_name  = "mykv20269090"
    location = "canada central"
    rg_name  = "dev-todoapp-rg"
    tags = {
      env   = "dev"
      owner = "myself"
    }
  }
}

bastionhosts = {
  bastionhosts1 = {
    bastionhost_name      = "todo-Bastionhost1"
    location              = "canada central"
    rg_name               = "dev-todoapp-rg"
    ip_configuration_name = "bastionhost_config_ip"
    subnet_name           = "AzureBastionSubnet"
    vnet_name             = "dev-todo-vnet"
    pip_name              = "bastionhosts_pip"
  }
}

logworkspaces = {
  logworkspaces1 = {
    workspace_name    = "myworkspae-dev"
    rg_name           = "dev-todoapp-rg"
    location          = "canada central"
    sku               = "PerGB2018"
    retention_in_days = 30
    tags = {
      env   = "dev"
      owner = "myself"
    }
  }
}
app_gateways = {
  appgw1 = {
    app_gateway_name = "myappgw-one"
    rg_name          = "dev-todoapp-rg"
    location         = "canada central"
    capacity         = 2
    frontend_port    = 80
    backend_port     = 80
    subnet_name      = "AzureApplicationGatewaySubnet"
    vnet_name        = "dev-todo-vnet"
    pip_name         = "frontend-appgatway-one-pip"
  }
}

nsgs = {
  nsg1 = {
    nsg_name = "vmss-nsg"
    location = "canada central"
    rg_name  = "dev-todoapp-rg"
    tags = {
      env   = "dev"
      owner = "myself"
    }
    security_rules = {
      rule1 = {
        name                       = "ssh"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
      rule1 = {
        name                       = "myrule"
        priority                   = 101
        direction                  = "Outbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
  }
}
