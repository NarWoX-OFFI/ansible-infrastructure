resource "proxmox_virtual_environment_vm" "srv_web" {
  name      = "srv-web-01"
  node_name = var.proxmox_node
  vm_id     = 600

  clone {
    vm_id = var.template_vmid
    full  = true
  }

  cpu {
    cores = 1
  }
  memory {
    dedicated = var.vm_memory
  }

  agent {
    enabled = true
    timeout = "30s"
  }

  network_device {
    bridge = var.vm_bridge
  }

  disk {
    datastore_id = var.vm_storage
    interface    = "scsi0"
    size         = 10
  }

  initialization {
    ip_config {
      ipv4 {
        address = "192.168.1.192/24"
        gateway = "192.168.1.1"
      }
    }
    user_account {
      username = "rudolph"
      keys     = [trimspace(file("~/.ssh/id_ansible.pub"))]
    }
  }
}

resource "proxmox_virtual_environment_vm" "srv_db" {
  name      = "srv-db-01"
  node_name = var.proxmox_node
  vm_id     = 601

  clone {
    vm_id = var.template_vmid
    full  = true
  }

  cpu {
    cores = 1
  }
  memory {
    dedicated = var.vm_memory
  }

  agent {
    enabled = true
    timeout = "30s"
  }

  network_device {
    bridge = var.vm_bridge
  }

  disk {
    datastore_id = var.vm_storage
    interface    = "scsi0"
    size         = 10
  }

  initialization {
    ip_config {
      ipv4 {
        address = "192.168.1.193/24"
        gateway = "192.168.1.1"
      }
    }
    user_account {
      username = "rudolph"
      keys     = [trimspace(file("~/.ssh/id_ansible.pub"))]
    }
  }
}
