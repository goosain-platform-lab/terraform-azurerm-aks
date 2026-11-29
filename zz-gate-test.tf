# THROWAWAY TEST of the security gate's detection. Never merge.
# SSH open to the whole internet: Trivy should rate it critical.
resource "azurerm_network_security_rule" "zz_gate_test" {
  name                        = "zz-gate-test-ssh-from-internet"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = "rg-zz-gate-test"
  network_security_group_name = "nsg-zz-gate-test"
}
