terraform {
  required_version = ">= 1.13.4"

  required_providers {
    oci = {
      source  = "oracle/oci"
      version = "7.32.0"
    }
  }

  # Isso é utilizado para salvar o state no Terraform Cloud
  backend "remote" {
    organization = ""

    workspaces {
      name = ""
    }
  }
}

provider "oci" {
  # Configuração será feita via variáveis de ambiente no Terraform Cloud
  private_key = var.oci_private_key
}
