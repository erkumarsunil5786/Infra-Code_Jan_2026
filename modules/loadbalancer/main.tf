resource "azurerm_lb" "load_balancer" {
  for_each            = var.internal_lb
  name                = each.value.lb_name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  sku                 = "Standard"

  frontend_ip_configuration {
    name                          = each.value.fip_name #"frontend-ip"
    subnet_id                     = data.azurerm_subnet.subnet[each.key].id
    private_ip_address_allocation = "Static"
    private_ip_address            = "10.0.2.100"

  }
}

# Create a Backend Address Pool for the Load Balancer
resource "azurerm_lb_backend_address_pool" "bepool" {
  for_each        = var.internal_lb
  name            = each.value.bap_name #"backend-pool"
  loadbalancer_id = azurerm_lb.load_balancer[each.key].id
}

# Create a Load Balancer Probe to check the health of the 
# Virtual Machines in the Backend Pool
resource "azurerm_lb_probe" "lb_probe" {
  for_each        = var.internal_lb
  loadbalancer_id = azurerm_lb.load_balancer[each.key].id
  name            = each.value.lbprobe_name #"test-probe"
  port            = 80
}

# Create a Load Balancer Rule to define how traffic will be
# distributed to the Virtual Machines in the Backend Pool
resource "azurerm_lb_rule" "lb_rule" {
  for_each                       = var.internal_lb
  loadbalancer_id                = azurerm_lb.load_balancer[each.key].id
  name                           = each.value.lb_rulename #"test-rule"
  protocol                       = "Tcp"
  frontend_port                  = 80
  backend_port                   = 80
  disable_outbound_snat          = true
  frontend_ip_configuration_name = each.value.fip_name #"frontend-ip"
  probe_id                       = azurerm_lb_probe.lb_probe[each.key].id
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.bepool[each.key].id]
}

resource "azurerm_network_interface_backend_address_pool_association" "bepool_assoc" {  
  network_interface_id    = azurerm_network_interface.backend_nic[count.index].id
  ip_configuration_name   = "internal"
  backend_address_pool_id = azurerm_lb_backend_address_pool.bepool[each.key].id
}