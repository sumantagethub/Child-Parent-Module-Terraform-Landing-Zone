# resource "azurerm_windows_virtual_machine" "winvm" {
#     for_each=var.windowvm
#   name                = each.value.name
#   resource_group_name = each.value.resource_group_name
#   location            = each.value.location
#   size                = each.value.size
#   admin_username      = each.value.admin_username
#   admin_password      = each.value.admin_password
#   network_interface_ids =each.value.network_interface_ids
#   patch_mode = each.value.patch_mode

#   os_disk {

#     caching              = each.value.os_key.caching
#     storage_account_type = each.value.os_key.storage_account_type
#   }

#   source_image_reference {
#     publisher = each.value.image_key.publisher
#     offer     = each.value.image_key.offer
#     sku       = each.value.image_key.sku
#     version   = each.value.image_key.version
#   }
# }

resource "azurerm_linux_virtual_machine" "linvm" {
for_each=var.linuxvmos
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  size                = each.value.size
  admin_username      = each.value.admin_username
  network_interface_ids = each.value.network_interface_ids
  patch_mode = each.value.patch_mode
  admin_ssh_key {
    username   = each.value.ssh_key.username
    public_key = file(each.value.ssh_key.public_key)
  }

  os_disk {
    caching              = each.value.os_disk_key.caching
    storage_account_type = each.value.os_disk_key.storage_account_type
  }

  source_image_reference {
    publisher = each.value.sir_key.publisher
    offer     = each.value.sir_key.offer
    sku       = each.value.sir_key.sku
    version   = each.value.sir_key.version
  }
}


