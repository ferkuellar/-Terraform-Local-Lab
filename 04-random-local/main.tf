terraform {
  required_version = ">= 1.14.0"

  required_providers {
    local = {
        source = "hashicorp/local"
        version = "~> 2.5"
    }

    random = {
        source = "hashicorp/random"
        version = "~> 3.6"
    }
  }
}

resource "random_string" "id" {
    length = 8
    special = false
    upper = false
  
}

resource "local_file" "archivo_random" {
    filename = "${path.module}/resultado-${random_string.id.result}.txt"
    content  = <<EOT
ID generado: ${random_string.id.result}
Ruta del modulo: ${path.module}
Practica local de Terraform con provider random local.
EOT
}

output "id_generado" {
    value = random_string.id.result
}

output "archivo_generado" {
  value = local_file.archivo_random.filename
}

