variable "resource_name_suffix" {
  description = "Sufixo dos recursos criados"
  type        = string
  default     = "enterprise"
}

variable "cidr_whitelist" {
  description = "CIDR para liberação SSH"
  type        = string
  default     = ""
}

variable "compartment_ocid" {
  description = "OCID do compartment onde os recursos serão criados"
  type        = string
}

variable "vcn_cidr_block" {
  description = "Faixa CIDR da VCN"
  type        = string
  default     = "192.168.0.0/24"
}

variable "region" {
  description = "Região OCI"
  type        = string
  default     = "sa-saopaulo-1"
}

variable "availability_domain" {
  description = "Domínio de disponibilidade onde criar as instâncias"
  type        = string
}

variable "ssh_public_key_path" {
  description = "Caminho da chave pública SSH"
  type        = string
  default     = "caminho_relativo/da_chave_ssh"
}

variable "instance_image_ocid" {
  description = "OCID da imagem (Ubuntu ou Oracle Linux)"
  type        = string
  default     = ""
}

variable "instance_shape" {
  description = "Shape da instância Always Free AMD64"
  type        = string
  default     = "VM.Standard.E2.1.Micro"
}

variable "instance_count" {
  description = "Quantidade de instâncias a criar"
  type        = number
  default     = 2
}

variable "oci_private_key" {
  description = "Private key content for OCI"
  type        = string
}