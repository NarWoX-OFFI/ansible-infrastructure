variable "proxmox_api_token" {
  type        = string
  description = "Token API Proxmox (format user@realm!tokenid=secret)"
  sensitive   = true
}

variable "proxmox_node" {
  type    = string
  default = "pve"
}

variable "vm_storage" {
  type    = string
  default = "VM-HDD-500"
}

variable "vm_bridge" {
  type    = string
  default = "vmbr0"
}

variable "vm_memory" {
  type    = number
  default = 2048
}

variable "template_vmid" {
  type    = number
  default = 9000
}
