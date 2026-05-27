resource "oci_core_instance" "vm-instance-a" {
  availability_domain = var.availability_domain
  compartment_id      = var.compartment_ocid
  display_name        = "vm01-${var.resource_name_suffix}"
  shape               = var.instance_shape

  shape_config {
    ocpus         = 1
    memory_in_gbs = 1
  }

  create_vnic_details {
    assign_public_ip = true
    subnet_id        = oci_core_subnet.main_subnet.id
    display_name     = "vm01-${var.resource_name_suffix}-vnic"
    hostname_label   = "vm01"
  }

  metadata = {
    ssh_authorized_keys = file(var.ssh_public_key_path)
  }

  source_details {
    source_type = "image"
    source_id   = var.instance_image_ocid
  }
}

resource "oci_core_instance" "vm-instance-b" {
  availability_domain = var.availability_domain
  compartment_id      = var.compartment_ocid
  display_name        = "vm02-${var.resource_name_suffix}"
  shape               = var.instance_shape

  shape_config {
    ocpus         = 1
    memory_in_gbs = 1
  }

  create_vnic_details {
    assign_public_ip = true
    assign_ipv6ip    = true
    subnet_id        = oci_core_subnet.main_subnet.id
    display_name     = "vm02-${var.resource_name_suffix}-vnic"
    hostname_label   = "vm02"
  }

  metadata = {
    ssh_authorized_keys = file(var.ssh_public_key_path)
  }

  source_details {
    source_type = "image"
    source_id   = var.instance_image_ocid
  }
}
