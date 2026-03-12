terraform {
 required_providers {
  vsphere = {
   source = "vmware/vsphere"
   version = "~> 2.0"
  }
 }
 required_version = ">= 1.0"
}
provider "vsphere" {
 user	="root"
 password	="P@$$wrd1234"
 vsphere_server	="192.168.1.36"
allow_unverified_ssl = true
}
data "vsphere_datacenter" "dc" {
 name = "ha_datacenter"
}
data "vsphere_resource_pool" "pool" {
 name = "resources"
 datacenter_id = data.vsphere_datacenter.dc.id
}
data "vsphere_datastore" "datastore" {
 name = "vm_datastore1"
 datacenter_id = data.vsphere_datacenter.dc.id
}
data "vsphere_network" "network" {
 name = "LAN-privé"
 datacenter_id = data.vsphere_datacenter.dc.id
}
resource "vsphere_virtual_machine" "ubuntu_vm" {
 count = 2
 name = "ubuntu_server-$(count.index)"
 resource_pool_id = data.vsphere_resource_pool.pool.id
 datastore_id = data.vsphere_datastore.datastore.id
 num_cpus = 2
 memory = 2048
 guest_id = "ubuntu64Guest"
 network_interface {
  network_id = data.vsphere_network.network.id
  adapter_type = "vmxnet3"
 }
 disk {
  label = "disk0"
  size = 20
 }
}
