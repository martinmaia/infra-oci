output "vcn_id" {
  description = "OCID da VCN criada"
  value       = oci_core_vcn.main_vcn.id
}

output "subnet_id" {
  description = "OCID da Subnet criada"
  value       = oci_core_subnet.main_subnet.id
}

output "vcn_cidr" {
  description = "Faixa de rede da VCN"
  value       = oci_core_vcn.main_vcn.cidr_block
}
