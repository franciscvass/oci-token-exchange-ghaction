terraform {  
  backend "oci" {
    config_file_profile = "DEFAULT"
    auth = "SecurityToken"
  }
}

provider "oci" {
  region               = var.region
  auth                 = "SecurityToken"
  config_file_profile  = "DEFAULT"
}

resource "oci_core_virtual_network" "demo_vcn" {
  cidr_block     = var.vcn_cidr_block
  compartment_id = var.compartment_ocid
  display_name   = var.vcn_display_name
}
