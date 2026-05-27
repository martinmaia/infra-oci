resource "oci_core_vcn" "main_vcn" {
  cidr_block     = var.vcn_cidr_block
  compartment_id = var.compartment_ocid
  display_name   = "vcn-${var.resource_name_suffix}"
  dns_label      = "${var.resource_name_suffix}"
  is_ipv6enabled = true
}

resource "oci_core_internet_gateway" "igw" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.main_vcn.id
  display_name   = "igw-${var.resource_name_suffix}"
  enabled        = true
}

resource "oci_core_default_route_table" "default_rt" {
  manage_default_resource_id = oci_core_vcn.main_vcn.default_route_table_id

  display_name = "default-rt-${var.resource_name_suffix}"

  route_rules {
    destination        = "0.0.0.0/0"
    destination_type   = "CIDR_BLOCK"
    network_entity_id  = oci_core_internet_gateway.igw.id
    description        = "Rota para saída via Internet Gateway"
  }

  route_rules {
    destination       = "::/0"
    destination_type  = "CIDR_BLOCK"
    network_entity_id = oci_core_internet_gateway.igw.id
    description       = "Rota para saída via Internet Gateway (IPv6)"
  }
}

resource "oci_core_default_security_list" "default_sl" {
  manage_default_resource_id = oci_core_vcn.main_vcn.default_security_list_id

  display_name = "default-sl-${var.resource_name_suffix}"

  # Regras de entrada (ingress)
  ingress_security_rules {
    protocol     = "all"
    source       = "${var.cidr_whitelist}"
    source_type  = "CIDR_BLOCK"
    description  = "Permitir todo tráfego do IP externo autorizado"
  }

  ingress_security_rules {
    protocol     = "all"
    source       = "192.168.0.0/24"
    source_type  = "CIDR_BLOCK"
    description  = "Permitir tráfego interno dentro da VCN"
  }

  ingress_security_rules {
    protocol     = "6"
    source       = "0.0.0.0/0"
    source_type  = "CIDR_BLOCK"
    description  = "Permitir conexões HTTP (porta 80) de qualquer origem"

    tcp_options {
        min = 80
        max = 80
    }
  }

  ingress_security_rules {
    protocol     = "6"
    source       = "0.0.0.0/0"
    source_type  = "CIDR_BLOCK"
    description  = "Permitir conexões HTTPS (porta 443) de qualquer origem"

    tcp_options {
        min = 443
        max = 443
    }
  }

  ingress_security_rules {
    protocol    = "6"
    source      = "::/0"
    source_type = "CIDR_BLOCK"

    tcp_options {
      min = 80
      max = 80
    }
  }

  ingress_security_rules {
    protocol    = "6"
    source      = "::/0"
    source_type = "CIDR_BLOCK"

    tcp_options {
      min = 443
      max = 443
    }
  }

  # Regras de saída (egress)
  egress_security_rules {
    protocol           = "all"
    destination        = "0.0.0.0/0"
    destination_type   = "CIDR_BLOCK"
    description        = "Permitir saída para a Internet"
  }

  egress_security_rules {
    protocol         = "all"
    destination      = "::/0"
    destination_type = "CIDR_BLOCK"
    description      = "Permitir saída IPv6"
  }
}

resource "oci_core_subnet" "main_subnet" {
  cidr_block                 = "192.168.0.0/24"
  compartment_id             = var.compartment_ocid
  vcn_id                     = oci_core_vcn.main_vcn.id
  display_name               = "subnet-${var.resource_name_suffix}"
  dns_label                  = "mainsubnet"
  prohibit_public_ip_on_vnic = false

  ipv6cidr_block = cidrsubnet(
    oci_core_vcn.main_vcn.ipv6cidr_blocks[0],
    8,
    0
  )

  # Usa os padrões da VCN (já atualizados)
  route_table_id     = oci_core_vcn.main_vcn.default_route_table_id
  security_list_ids  = [oci_core_vcn.main_vcn.default_security_list_id]
}