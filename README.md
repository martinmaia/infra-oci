# infrastructure-oci

# Docs de apoio

[OCI Terraform Registry](https://registry.terraform.io/providers/oracle/oci/latest/docs)

[OCI com Terraform](https://www.oracle.com/br/technical-resources/articles/cloudcomp/terraform-com-cloud.html)

[Terraform Cloud Docs](https://developer.hashicorp.com/terraform/cloud-docs)

## Terraform Cloud Env

* **availability_domain**: Gerado dinamicamente por account no OCI
* **compartment_ocid**: ID do compartment (mesma funcionalidade do Resource Group no Azure)
* **instance_image_ocid**: Gerado dinamicamente por availability domain no OCI
* **ssh_public_key_path**: Caminho da chave SSH no repositório

## Linux Env

* **OCI_FINGERPRINT**:
* **OCI_PRIVATE_KEY**:
* **OCI_REGION**:
* **OCI_TENANCY_OCID**:
* **OCI_USER_OCID**:

## Terraform Cloud & API Keys OCI

* Acessar Oracle Cloud
* Navegar no profile do usuário
* Acessar tokens and keys
* Add API Key
* Gerar API Key -> Baixar private e public key

Exemplo de output:
```
    [DEFAULT]
    user=ocid1.user.oc1....
    fingerprint=bd:53:d8:2e:.....
    tenancy=ocid1.tenancy.oc1....
    region=sa-saopaulo-1
    key_file=<path to your private keyfile>
```