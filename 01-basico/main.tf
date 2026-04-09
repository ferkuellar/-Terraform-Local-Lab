terraform {
  required_version = ">=1.14.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

resource "local_file" "hola" {
  filename = "${path.module}/hola.txt"
  content  = "Hola fernando, esta es tu primera practica local con Terraform"

}