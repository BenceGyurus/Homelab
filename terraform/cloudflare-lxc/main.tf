terraform {
  required_providers {
    proxmox = {
      source  = "telmate/proxmox"
      version = "<version tag>"
    }
  }
}

provider "proxmox" {
  endpoint = var.proxmox_host
  username = var.proxmox_username
  password = var.proxmox_password
  insecure = true
}

resource "proxmox_lxc" "basic" {
  target_node  = "pve"
  hostname     = "lxc-basic"
  ostemplate   = "local:tzst/debian-12-standard_12.12-1_amd64.tar.zst"
  password     = var.vm_password
  unprivileged = true

  ssh_public_keys = vars.ssh_key
  vmid = 107
  swap = 0
  memory = 512
  cores = 1



  rootfs {
    storage = "vm-disk"
    size    = "5G"
  }
  network {
    name   = "eth0"
    bridge = "vmbr0"
    ip     = "192.168.100.247/24"
    gw     = "192.168.100.1"
  }
}
