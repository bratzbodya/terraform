resource "proxmox_virtual_environment_vm" "app_01" {
  name      = "app-01"
  node_name = "proxmox"
  vm_id     = 101

  clone {
    vm_id = 9000
    full  = true
  }

  agent {
    enabled = true
  }

  cpu {
    cores = 2
  }

  memory {
    dedicated = 2048
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "scsi0"
    size         = 20
  }

  network_device {
    bridge = "vmbr0"
  }

  initialization {
    ip_config {
      ipv4 { address = "dhcp" }
    }

    user_account {
      username = "ubuntu"
      keys     = [file(var.ssh_public_key)]
    }
  }
}